import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/app_localizations.dart';
import '../widgets/statistics/category_chart_card.dart';
import '../widgets/statistics/daily_focus_chart.dart';
import '../widgets/statistics/focus_summary_card.dart';
import '../widgets/statistics/monthly_focus_card.dart';
import '../widgets/statistics/statistics_header.dart';
import '../widgets/statistics/statistics_overview.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({
    super.key,
  });

  @override
  State<StatisticsScreen> createState() {
    return _StatisticsScreenState();
  }
}

class _StatisticsScreenState
    extends State<StatisticsScreen> {
  final SupabaseClient _supabase =
      Supabase.instance.client;

  bool _isLoading = true;
  String? _errorMessageKey;

  int _totalTasks = 0;
  int _completedTasks = 0;
  int _totalFocusMinutes = 0;

  Map<String, double> _dailyFocusData =
      <String, double>{};

  Map<String, double> _categoryFocusData =
      <String, double>{};

  Map<String, double> _monthlyFocusData =
      <String, double>{};

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    final User? user =
        _supabase.auth.currentUser;

    if (user == null) {
      if (!mounted) {
        return;
      }

      setState(() {
        _isLoading = false;
        _errorMessageKey =
            'loginRequired';
      });

      return;
    }

    try {
      final List<Map<String, dynamic>>
          schedules =
          await _supabase
              .from('schedules')
              .select(
                'id, title, category, '
                'duration_minutes, scheduled_at, completed',
              )
              .eq(
                'user_id',
                user.id,
              )
              .order(
                'scheduled_at',
                ascending: true,
              );

      int completedTasks = 0;
      int totalFocusMinutes = 0;

      final Map<String, double> dailyData =
          <String, double>{};

      final Map<String, double> categoryData =
          <String, double>{};

      final Map<String, double> monthlyData =
          <String, double>{};

      final DateTime now =
          DateTime.now();

      final DateTime startOfCurrentWeek =
          _startOfWeek(now);

      final DateTime endOfCurrentWeek =
          startOfCurrentWeek.add(
        const Duration(
          days: 7,
        ),
      );

      for (
        final Map<String, dynamic>
            schedule
        in schedules
      ) {
        final bool completed =
            schedule['completed'] == true;

        if (!completed) {
          continue;
        }

        completedTasks++;

        final int durationMinutes =
            _readPositiveInt(
          schedule['duration_minutes'],
        );

        totalFocusMinutes +=
            durationMinutes;

        _addCategoryData(
          categoryData: categoryData,
          schedule: schedule,
          durationMinutes:
              durationMinutes,
        );

        _addDateData(
          dailyData: dailyData,
          monthlyData: monthlyData,
          schedule: schedule,
          durationMinutes:
              durationMinutes,
          currentYear: now.year,
          startOfCurrentWeek:
              startOfCurrentWeek,
          endOfCurrentWeek:
              endOfCurrentWeek,
        );
      }

      if (!mounted) {
        return;
      }

      setState(() {
        _totalTasks =
            schedules.length;

        _completedTasks =
            completedTasks;

        _totalFocusMinutes =
            totalFocusMinutes;

        _dailyFocusData =
            _createOrderedDailyData(
          dailyData,
        );

        _categoryFocusData =
            _sortCategoryData(
          categoryData,
        );

        _monthlyFocusData =
            _createOrderedMonthlyData(
          monthlyData,
        );

        _isLoading = false;
        _errorMessageKey = null;
      });
    } catch (error, stackTrace) {
      debugPrint(
        'Error loading statistics: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) {
        return;
      }

      setState(() {
        _isLoading = false;
        _errorMessageKey =
            'loadError';
      });
    }
  }

  void _addCategoryData({
    required Map<String, double>
        categoryData,
    required Map<String, dynamic>
        schedule,
    required int durationMinutes,
  }) {
    if (durationMinutes <= 0) {
      return;
    }

    final String rawCategory =
        schedule['category']
                ?.toString()
                .trim() ??
            '';

    final String category =
        rawCategory.isEmpty
            ? 'Other'
            : rawCategory;

    categoryData[category] =
        (categoryData[category] ?? 0) +
            durationMinutes.toDouble();
  }

  void _addDateData({
    required Map<String, double>
        dailyData,
    required Map<String, double>
        monthlyData,
    required Map<String, dynamic>
        schedule,
    required int durationMinutes,
    required int currentYear,
    required DateTime startOfCurrentWeek,
    required DateTime endOfCurrentWeek,
  }) {
    if (durationMinutes <= 0) {
      return;
    }

    final String? scheduledAtValue =
        schedule['scheduled_at']
            ?.toString();

    if (scheduledAtValue == null ||
        scheduledAtValue.isEmpty) {
      return;
    }

    final DateTime? parsedDate =
        DateTime.tryParse(
      scheduledAtValue,
    );

    if (parsedDate == null) {
      return;
    }

    final DateTime scheduledAt =
        parsedDate.toLocal();

    final bool isInCurrentWeek =
        !scheduledAt.isBefore(
              startOfCurrentWeek,
            ) &&
            scheduledAt.isBefore(
              endOfCurrentWeek,
            );

    if (isInCurrentWeek) {
      final String dayKey =
          _getDayName(
        scheduledAt.weekday,
      );

      dailyData[dayKey] =
          (dailyData[dayKey] ?? 0) +
              durationMinutes.toDouble();
    }

    if (scheduledAt.year ==
        currentYear) {
      final String monthKey =
          _getMonthName(
        scheduledAt.month,
      );

      monthlyData[monthKey] =
          (monthlyData[monthKey] ?? 0) +
              durationMinutes.toDouble();
    }
  }

  DateTime _startOfWeek(
    DateTime date,
  ) {
    final DateTime localDate =
        DateTime(
      date.year,
      date.month,
      date.day,
    );

    return localDate.subtract(
      Duration(
        days:
            localDate.weekday - 1,
      ),
    );
  }

  int _readPositiveInt(
    dynamic value,
  ) {
    int result = 0;

    if (value is int) {
      result = value;
    } else if (value is num) {
      result = value.toInt();
    } else {
      result = int.tryParse(
            value?.toString() ?? '',
          ) ??
          0;
    }

    if (result < 0) {
      return 0;
    }

    return result;
  }

  Map<String, double>
      _createOrderedDailyData(
    Map<String, double> data,
  ) {
    const List<String> days =
        <String>[
      'Mon',
      'Tue',
      'Wed',
      'Thu',
      'Fri',
      'Sat',
      'Sun',
    ];

    return <String, double>{
      for (final String day in days)
        day: data[day] ?? 0,
    };
  }

  Map<String, double>
      _createOrderedMonthlyData(
    Map<String, double> data,
  ) {
    const List<String> months =
        <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return <String, double>{
      for (
        final String month
        in months
      )
        month:
            data[month] ?? 0,
    };
  }

  Map<String, double>
      _sortCategoryData(
    Map<String, double> data,
  ) {
    final List<MapEntry<String, double>>
        entries =
        data.entries.toList()
          ..sort(
            (
              MapEntry<String, double> a,
              MapEntry<String, double> b,
            ) {
              return b.value.compareTo(
                a.value,
              );
            },
          );

    return <String, double>{
      for (
        final MapEntry<String, double>
            entry
        in entries
      )
        entry.key: entry.value,
    };
  }

  String _getDayName(
    int weekday,
  ) {
    const List<String> days =
        <String>[
      'Mon',
      'Tue',
      'Wed',
      'Thu',
      'Fri',
      'Sat',
      'Sun',
    ];

    if (weekday < 1 ||
        weekday > 7) {
      return 'Mon';
    }

    return days[weekday - 1];
  }

  String _getMonthName(
    int month,
  ) {
    const List<String> months =
        <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    if (month < 1 ||
        month > 12) {
      return 'Jan';
    }

    return months[month - 1];
  }

  double get _completionPercentage {
    if (_totalTasks == 0) {
      return 0;
    }

    final double percentage =
        (_completedTasks /
                _totalTasks) *
            100;

    return percentage.clamp(
      0,
      100,
    );
  }

  double get _totalFocusHours {
    return _totalFocusMinutes / 60;
  }

  Future<void>
      _refreshStatistics() async {
    if (!mounted) {
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessageKey = null;
    });

    await _loadStatistics();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final ThemeData theme =
        Theme.of(context);

    return Scaffold(
      backgroundColor:
          theme.scaffoldBackgroundColor,
      body: SafeArea(
        bottom: false,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
  if (_isLoading) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  if (_errorMessageKey != null) {
    return _buildErrorState();
  }

  return RefreshIndicator(
    onRefresh: _refreshStatistics,
    child: LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final double availableWidth =
            constraints.maxWidth;

        final double horizontalPadding =
            _getHorizontalPadding(
          availableWidth,
        );

        final double maximumContentWidth =
            _getMaximumContentWidth(
          availableWidth,
        );

        return SingleChildScrollView(
          physics:
              const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            16,
            horizontalPadding,
            100,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: maximumContentWidth,
              ),
              child: SizedBox(
                width: double.infinity,
                child: _buildResponsiveContent(
                  availableWidth,
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}

  Widget _buildErrorState() {
    final AppLocalizations
        localizations =
        AppLocalizations.of(context)!;

    final String errorMessage =
        _errorMessageKey ==
                'loginRequired'
            ? localizations
                .pleaseLoginToViewSchedules
            : localizations
                .unableToLoadSchedules;

    return RefreshIndicator(
      onRefresh:
          _refreshStatistics,
      child: SingleChildScrollView(
        physics:
            const AlwaysScrollableScrollPhysics(),
        child: SizedBox(
          height:
              MediaQuery.sizeOf(context)
                      .height *
                  0.75,
          child: Center(
            child: Padding(
              padding:
                  const EdgeInsets.all(
                24,
              ),
              child: Column(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  const Icon(
                    Icons
                        .bar_chart_rounded,
                    size: 52,
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Text(
                    errorMessage,
                    textAlign:
                        TextAlign.center,
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  FilledButton.icon(
                    onPressed:
                        _refreshStatistics,
                    icon: const Icon(
                      Icons
                          .refresh_rounded,
                    ),
                    label: Text(
                      localizations
                          .tryAgain,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResponsiveContent(
    double availableWidth,
  ) {
    final bool isPhone =
        availableWidth < 600;

    final bool isTablet =
        availableWidth >= 600 &&
            availableWidth < 1000;

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.stretch,
      children: [
        const StatisticsHeader(),

        const SizedBox(
          height: 14,
        ),

        FocusSummaryCard(
          totalFocusHours:
              _totalFocusHours,
          completedTasks:
              _completedTasks,
        ),

        const SizedBox(
          height: 14,
        ),

        StatisticsOverview(
          totalTasks:
              _totalTasks,
          completedTasks:
              _completedTasks,
          completionPercentage:
              _completionPercentage,
        ),

        const SizedBox(
          height: 14,
        ),

        DailyFocusChart(
          dailyData:
              _dailyFocusData,
        ),

        const SizedBox(
          height: 14,
        ),

        if (isPhone)
          _buildPhoneCharts()
        else if (isTablet)
          _buildTabletCharts()
        else
          _buildDesktopCharts(),
      ],
    );
  }

  Widget _buildPhoneCharts() {
  return LayoutBuilder(
    builder: (
      BuildContext context,
      BoxConstraints constraints,
    ) {
      final double width =
          constraints.maxWidth;

      // Very narrow phone:
      // keep cards vertically stacked.
      if (width < 360) {
        return Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch,
          children: [
            CategoryChartCard(
              categoryData:
                  _categoryFocusData,
            ),
            const SizedBox(
              height: 14,
            ),
            MonthlyFocusCard(
              monthlyData:
                  _monthlyFocusData,
            ),
          ],
        );
      }

      // Normal phone:
      // show both cards side by side.
      return Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Expanded(
            child: CategoryChartCard(
              categoryData:
                  _categoryFocusData,
            ),
          ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            child: MonthlyFocusCard(
              monthlyData:
                  _monthlyFocusData,
            ),
          ),
        ],
      );
    },
  );
}
  Widget _buildTabletCharts() {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 6,
          child:
              CategoryChartCard(
            categoryData:
                _categoryFocusData,
          ),
        ),
        const SizedBox(
          width: 16,
        ),
        Expanded(
          flex: 4,
          child:
              MonthlyFocusCard(
            monthlyData:
                _monthlyFocusData,
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopCharts() {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 6,
          child:
              CategoryChartCard(
            categoryData:
                _categoryFocusData,
          ),
        ),
        const SizedBox(
          width: 16,
        ),
        Expanded(
          flex: 4,
          child:
              MonthlyFocusCard(
            monthlyData:
                _monthlyFocusData,
          ),
        ),
      ],
    );
  }

  double _getHorizontalPadding(
    double availableWidth,
  ) {
    if (availableWidth < 600) {
      return 18;
    }

    if (availableWidth < 1000) {
      return 24;
    }

    return 32;
  }

  double _getMaximumContentWidth(
    double availableWidth,
  ) {
    if (availableWidth < 600) {
      return availableWidth;
    }

    if (availableWidth < 1000) {
      return 900;
    }

    return 1200;
  }
}