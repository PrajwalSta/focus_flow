import 'package:flutter/material.dart';

<<<<<<< HEAD
import '../../l10n/app_localizations.dart';
=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
import '../theme/validators.dart';
import '../widgets/privacy/common/custom_card.dart';
import '../widgets/privacy/common/custom_text_field.dart';
import '../widgets/privacy/common/primary_button.dart';

class ChangePasswordCard extends StatefulWidget {
  final Future<void> Function(
    String currentPassword,
    String newPassword,
  )? onUpdatePassword;

  const ChangePasswordCard({
    super.key,
    this.onUpdatePassword,
  });

  @override
<<<<<<< HEAD
  State<ChangePasswordCard> createState() =>
      _ChangePasswordCardState();
}

class _ChangePasswordCardState
    extends State<ChangePasswordCard>
    with SingleTickerProviderStateMixin {
  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  final TextEditingController _currentController =
      TextEditingController();

  final TextEditingController _newController =
      TextEditingController();

  final TextEditingController _confirmController =
      TextEditingController();
=======
  State<ChangePasswordCard> createState() => _ChangePasswordCardState();
}

class _ChangePasswordCardState extends State<ChangePasswordCard>
    with SingleTickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _currentController = TextEditingController();
  final TextEditingController _newController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

  late final AnimationController _arrowController;

  bool _expanded = false;
  bool _loading = false;

<<<<<<< HEAD
  PasswordStrength _passwordStrength =
      PasswordStrength.none;

  AppLocalizations get _localizations =>
      AppLocalizations.of(context)!;
=======
  String _strengthText = '';
  Color _strengthColor = Colors.transparent;
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

  @override
  void initState() {
    super.initState();

    _arrowController = AnimationController(
      vsync: this,
<<<<<<< HEAD
      duration: const Duration(
        milliseconds: 250,
      ),
    );

    _newController.addListener(
      _checkPasswordStrength,
    );
=======
      duration: const Duration(milliseconds: 250),
    );

    _newController.addListener(_checkPasswordStrength);
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
  }

  @override
  void dispose() {
<<<<<<< HEAD
    _newController.removeListener(
      _checkPasswordStrength,
    );
=======
    _newController.removeListener(_checkPasswordStrength);
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

    _arrowController.dispose();
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();

    super.dispose();
  }

  void _toggleCard() {
    setState(() {
      _expanded = !_expanded;
    });

    if (_expanded) {
      _arrowController.forward();
    } else {
      _arrowController.reverse();
    }
  }

  void _checkPasswordStrength() {
<<<<<<< HEAD
    final String password =
        _newController.text;

    if (!mounted) {
      return;
    }

    PasswordStrength strength;

    if (password.isEmpty) {
      strength = PasswordStrength.none;
    } else if (password.length < 6) {
      strength = PasswordStrength.weak;
    } else if (password.length < 10) {
      strength = PasswordStrength.medium;
    } else {
      strength = PasswordStrength.strong;
    }

    if (_passwordStrength == strength) {
      return;
    }

    setState(() {
      _passwordStrength = strength;
    });
  }

  String get _strengthText {
    switch (_passwordStrength) {
      case PasswordStrength.weak:
        return _localizations.weakPassword;

      case PasswordStrength.medium:
        return _localizations.mediumPassword;

      case PasswordStrength.strong:
        return _localizations.strongPassword;

      case PasswordStrength.none:
        return '';
    }
  }

  Color get _strengthColor {
    switch (_passwordStrength) {
      case PasswordStrength.weak:
        return Colors.red;

      case PasswordStrength.medium:
        return Colors.orange;

      case PasswordStrength.strong:
        return Colors.green;

      case PasswordStrength.none:
        return Colors.transparent;
    }
  }

  Future<void> _updatePassword() async {
    FocusScope.of(context).unfocus();

    final bool isValid =
        _formKey.currentState?.validate() ??
            false;

    if (!isValid) {
      return;
    }

    if (widget.onUpdatePassword == null) {
      _showMessage(
        _localizations
            .passwordUpdateServiceNotConnected,
      );

=======
    final password = _newController.text;

    if (!mounted) return;

    setState(() {
      if (password.isEmpty) {
        _strengthText = '';
        _strengthColor = Colors.transparent;
      } else if (password.length < 6) {
        _strengthText = 'Weak Password';
        _strengthColor = Colors.red;
      } else if (password.length < 10) {
        _strengthText = 'Medium Password';
        _strengthColor = Colors.orange;
      } else {
        _strengthText = 'Strong Password';
        _strengthColor = Colors.green;
      }
    });
  }

  Future<void> _updatePassword() async {
    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.validate() ?? false)) {
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      return;
    }

    setState(() {
      _loading = true;
    });

    try {
<<<<<<< HEAD
      await widget.onUpdatePassword!(
        _currentController.text.trim(),
        _newController.text.trim(),
      );

      if (!mounted) {
        return;
      }

      _showMessage(
        _localizations
            .passwordUpdatedSuccessfully,
=======
      if (widget.onUpdatePassword != null) {
        await widget.onUpdatePassword!(
          _currentController.text.trim(),
          _newController.text.trim(),
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password updated successfully'),
        ),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      );

      _currentController.clear();
      _newController.clear();
      _confirmController.clear();

      setState(() {
        _expanded = false;
<<<<<<< HEAD
        _passwordStrength =
            PasswordStrength.none;
=======
        _strengthText = '';
        _strengthColor = Colors.transparent;
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      });

      _arrowController.reverse();
    } catch (error) {
<<<<<<< HEAD
      if (!mounted) {
        return;
      }

      final String message = error
          .toString()
          .replaceFirst(
            'Exception: ',
            '',
          )
          .trim();

      _showMessage(
        message.isEmpty
            ? _localizations
                .unableToUpdatePassword
            : message,
=======
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString()),
        ),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      );
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

<<<<<<< HEAD
  void _showMessage(
    String message,
  ) {
    if (!mounted) {
      return;
    }

    final ScaffoldMessengerState messenger =
        ScaffoldMessenger.of(context);

    messenger.hideCurrentSnackBar();

    messenger.showSnackBar(
      SnackBar(
        content: Text(
          message,
        ),
        behavior:
            SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    return Semantics(
      container: true,
      label: localizations.changePassword,
      child: AnimatedSize(
        duration: const Duration(
          milliseconds: 250,
        ),
        curve: Curves.easeInOut,
        child: CustomCard(
          child: Column(
            children: [
              _buildHeader(
                context,
                localizations,
              ),
              _buildExpandedForm(
                localizations,
              ),
            ],
          ),
=======
  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      child: CustomCard(
        child: Column(
          children: [
            _buildHeader(context),
            _buildExpandedForm(),
          ],
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        ),
      ),
    );
  }

<<<<<<< HEAD
  Widget _buildHeader(
    BuildContext context,
    AppLocalizations localizations,
  ) {
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    return Semantics(
      button: true,
      expanded: _expanded,
      child: InkWell(
        borderRadius:
            BorderRadius.circular(14),
        onTap: _loading
            ? null
            : _toggleCard,
        child: Padding(
          padding:
              const EdgeInsets.symmetric(
            vertical: 4,
          ),
          child: Row(
            children: [
              _buildIconBox(context),

              const SizedBox(
                width: 14,
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations
                          .changePassword,
                      style: theme
                          .textTheme
                          .titleMedium
                          ?.copyWith(
                        color:
                            colorScheme.onSurface,
                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),

                    const SizedBox(
                      height: 4,
                    ),

                    Text(
                      localizations
                          .updateLoginPassword,
                      style: theme
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                        color: colorScheme
                            .onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              RotationTransition(
                turns: Tween<double>(
                  begin: 0,
                  end: 0.5,
                ).animate(
                  _arrowController,
                ),
                child: Icon(
                  Icons.keyboard_arrow_down,
                  color: colorScheme
                      .onSurfaceVariant,
                ),
              ),
            ],
          ),
=======
  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: _toggleCard,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            _buildIconBox(context),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Change Password',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Update your login password',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            RotationTransition(
              turns: Tween<double>(
                begin: 0,
                end: 0.5,
              ).animate(_arrowController),
              child: Icon(
                Icons.keyboard_arrow_down,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        ),
      ),
    );
  }

<<<<<<< HEAD
  Widget _buildExpandedForm(
    AppLocalizations localizations,
  ) {
    return AnimatedCrossFade(
      duration: const Duration(
        milliseconds: 250,
      ),
      crossFadeState: _expanded
          ? CrossFadeState.showSecond
          : CrossFadeState.showFirst,
      firstChild:
          const SizedBox.shrink(),
      secondChild: Padding(
        padding: const EdgeInsets.only(
          top: 20,
        ),
=======
  Widget _buildExpandedForm() {
    return AnimatedCrossFade(
      duration: const Duration(milliseconds: 250),
      crossFadeState:
          _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      firstChild: const SizedBox.shrink(),
      secondChild: Padding(
        padding: const EdgeInsets.only(top: 20),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
<<<<<<< HEAD
                controller:
                    _currentController,
                hintText: localizations
                    .currentPassword,
                prefixIcon:
                    Icons.lock_outline,
                isPassword: true,
                validator: (
                  String? value,
                ) {
                  return Validators
                      .validatePassword(
                    value ?? '',
                  );
                },
              ),

              const SizedBox(
                height: 16,
              ),

              CustomTextField(
                controller:
                    _newController,
                hintText:
                    localizations.newPassword,
                prefixIcon:
                    Icons.lock_reset,
                isPassword: true,
                validator: (
                  String? value,
                ) {
                  return Validators
                      .validatePassword(
                    value ?? '',
                  );
                },
              ),

              if (_passwordStrength !=
                  PasswordStrength.none) ...[
                const SizedBox(
                  height: 8,
                ),
                _buildStrengthMessage(),
              ],

              const SizedBox(
                height: 16,
              ),

              CustomTextField(
                controller:
                    _confirmController,
                hintText: localizations
                    .confirmPassword,
                prefixIcon: Icons
                    .lock_person_outlined,
                isPassword: true,
                validator: (
                  String? value,
                ) {
                  return Validators
                      .validateConfirmPassword(
=======
                controller: _currentController,
                hintText: 'Current Password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
                validator: (value) {
                  return Validators.validatePassword(value ?? '');
                },
              ),

              const SizedBox(height: 16),

              CustomTextField(
                controller: _newController,
                hintText: 'New Password',
                prefixIcon: Icons.lock_reset,
                isPassword: true,
                validator: (value) {
                  return Validators.validatePassword(value ?? '');
                },
              ),

              if (_strengthText.isNotEmpty) ...[
                const SizedBox(height: 8),
                _buildStrengthMessage(),
              ],

              const SizedBox(height: 16),

              CustomTextField(
                controller: _confirmController,
                hintText: 'Confirm Password',
                prefixIcon: Icons.lock_person_outlined,
                isPassword: true,
                validator: (value) {
                  return Validators.validateConfirmPassword(
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                    _newController.text,
                    value ?? '',
                  );
                },
              ),

<<<<<<< HEAD
              const SizedBox(
                height: 24,
              ),

              PrimaryButton(
                title: localizations
                    .updatePassword,
                icon: Icons
                    .check_circle_outline,
                loading: _loading,
                onPressed: _loading
                    ? () {}
                    : () async {
                        await _updatePassword();
                      },
=======
              const SizedBox(height: 24),

              PrimaryButton(
                title: 'Update Password',
                icon: Icons.check_circle_outline,
                loading: _loading,
                onPressed: _updatePassword,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStrengthMessage() {
    return Align(
      alignment: Alignment.centerLeft,
<<<<<<< HEAD
      child: Semantics(
        label: _strengthText,
        child: Row(
          children: [
            Icon(
              Icons.shield,
              color: _strengthColor,
              size: 16,
            ),

            const SizedBox(
              width: 6,
            ),

            Flexible(
              child: Text(
                _strengthText,
                style: TextStyle(
                  color: _strengthColor,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
=======
      child: Row(
        children: [
          Icon(
            Icons.shield,
            color: _strengthColor,
            size: 16,
          ),
          const SizedBox(width: 6),
          Text(
            _strengthText,
            style: TextStyle(
              color: _strengthColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      ),
    );
  }

<<<<<<< HEAD
  Widget _buildIconBox(
    BuildContext context,
  ) {
    final ColorScheme colorScheme =
        Theme.of(context).colorScheme;
=======
  Widget _buildIconBox(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

    return Container(
      height: 42,
      width: 42,
      decoration: BoxDecoration(
<<<<<<< HEAD
        color: colorScheme.secondary
            .withValues(
          alpha: 0.15,
        ),
=======
        color: colorScheme.secondary.withValues(alpha: 0.15),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.lock_outline,
        color: colorScheme.secondary,
      ),
    );
  }
<<<<<<< HEAD
}

enum PasswordStrength {
  none,
  weak,
  medium,
  strong,
=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
}