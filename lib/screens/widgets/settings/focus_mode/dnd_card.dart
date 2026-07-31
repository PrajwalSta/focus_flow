import 'package:flutter/material.dart';

<<<<<<< HEAD
import '../../../../l10n/app_localizations.dart';
=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
import '../../../theme/app_constants.dart';
import 'custom_switch.dart';
import 'time_picker_box.dart';

class DndCard extends StatelessWidget {
  final bool enabled;
  final ValueChanged<bool> onChanged;

<<<<<<< HEAD
  final TimeOfDay startTime;
  final TimeOfDay endTime;

  final ValueChanged<TimeOfDay>
      onStartTimeChanged;

  final ValueChanged<TimeOfDay>
      onEndTimeChanged;

=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
  const DndCard({
    super.key,
    required this.enabled,
    required this.onChanged,
<<<<<<< HEAD
    required this.startTime,
    required this.endTime,
    required this.onStartTimeChanged,
    required this.onEndTimeChanged,
  });

  Future<void> _selectStartTime(
    BuildContext context,
  ) async {
    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final TimeOfDay? selectedTime =
        await showTimePicker(
      context: context,
      initialTime: startTime,
      helpText:
          localizations.selectDndStartTime,
      cancelText:
          localizations.cancel,
      confirmText:
          localizations.ok,
    );

    if (selectedTime == null) {
      return;
    }

    onStartTimeChanged(
      selectedTime,
    );
  }

  Future<void> _selectEndTime(
    BuildContext context,
  ) async {
    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final TimeOfDay? selectedTime =
        await showTimePicker(
      context: context,
      initialTime: endTime,
      helpText:
          localizations.selectDndEndTime,
      cancelText:
          localizations.cancel,
      confirmText:
          localizations.ok,
    );

    if (selectedTime == null) {
      return;
    }

    onEndTimeChanged(
      selectedTime,
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final String formattedStartTime =
        startTime.format(context);

    final String formattedEndTime =
        endTime.format(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppConstants.lg,
      ),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius:
            BorderRadius.circular(20),
        border: Border.all(
          color: theme.dividerColor
              .withValues(
            alpha: 0.4,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
=======
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.lg),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.dividerColor.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
<<<<<<< HEAD
                  localizations
                      .doNotDisturb,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: theme
                      .textTheme
                      .titleMedium
                      ?.copyWith(
                    color:
                        colorScheme.onSurface,
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(
                width: 12,
              ),

=======
                  "Do Not Disturb",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
              CustomSwitch(
                value: enabled,
                onChanged: onChanged,
              ),
            ],
          ),

<<<<<<< HEAD
          const SizedBox(
            height: AppConstants.lg,
          ),

          Row(
            children: [
              Expanded(
                child: Semantics(
                  button: true,
                  enabled: enabled,
                  label:
                      '${localizations.start}: $formattedStartTime',
                  child: GestureDetector(
                    onTap: enabled
                        ? () {
                            _selectStartTime(
                              context,
                            );
                          }
                        : null,
                    behavior:
                        HitTestBehavior.opaque,
                    child: IgnorePointer(
                      child: AnimatedOpacity(
                        duration:
                            const Duration(
                          milliseconds: 200,
                        ),
                        opacity:
                            enabled ? 1 : 0.5,
                        child:
                            TimePickerBox(
                          title:
                              localizations.start,
                          time:
                              formattedStartTime,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(
                width: AppConstants.md,
              ),

              Expanded(
                child: Semantics(
                  button: true,
                  enabled: enabled,
                  label:
                      '${localizations.end}: $formattedEndTime',
                  child: GestureDetector(
                    onTap: enabled
                        ? () {
                            _selectEndTime(
                              context,
                            );
                          }
                        : null,
                    behavior:
                        HitTestBehavior.opaque,
                    child: IgnorePointer(
                      child: AnimatedOpacity(
                        duration:
                            const Duration(
                          milliseconds: 200,
                        ),
                        opacity:
                            enabled ? 1 : 0.5,
                        child:
                            TimePickerBox(
                          title:
                              localizations.end,
                          time:
                              formattedEndTime,
                        ),
                      ),
                    ),
                  ),
=======
          const SizedBox(height: AppConstants.lg),

          const Row(
            children: [
              Expanded(
                child: TimePickerBox(
                  title: "Start",
                  time: "10:00 PM",
                ),
              ),
              SizedBox(width: AppConstants.md),
              Expanded(
                child: TimePickerBox(
                  title: "End",
                  time: "07:00 AM",
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}