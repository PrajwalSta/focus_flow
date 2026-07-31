import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../services/MFA Auth/biometric_auth_service.dart';
import '../../services/MFA Auth/biometric_setting_service.dart';
import '../main_screen.dart';
import '../theme/app_colors.dart';
import '../widgets/auth/auth_background.dart';
import '../widgets/auth/auth_button.dart';
import '../widgets/auth/auth_divider.dart';
import '../widgets/auth/auth_header.dart';
import '../widgets/auth/auth_text_field.dart';
import '../widgets/auth/social_login_section.dart';
import 'forgot_password_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
  });

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {
  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  final BiometricAuthService biometricAuthService =
      BiometricAuthService.instance;

  final BiometricSettingService
      biometricSettingService =
      BiometricSettingService.instance;

  bool hidePassword = true;
  bool isLoading = false;

  bool isCheckingBiometrics = true;
  bool isBiometricLoading = false;
  bool isBiometricAvailable = false;
  bool isBiometricEnabled = false;
  bool hasSavedSession = false;

  String biometricName = 'Biometric';

  @override
  void initState() {
    super.initState();

    _initializeLoginScreen();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    if (biometricAuthService.isAuthenticating) {
      biometricAuthService.cancelAuthentication();
    }

    super.dispose();
  }

  // ==========================================================
  // INITIALIZE LOGIN SCREEN
  // ==========================================================
  Future<void> _initializeLoginScreen() async {
    await _checkBiometricLogin();
  }

  // ==========================================================
  // SHOW MESSAGE
  // ==========================================================
  void _showMessage(
    String message, {
    bool isError = true,
  }) {
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
          ),
          backgroundColor: isError
              ? Colors.redAccent
              : Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // ==========================================================
  // CHECK BIOMETRIC LOGIN
  // ==========================================================
  Future<void> _checkBiometricLogin() async {
    if (mounted) {
      setState(() {
        isCheckingBiometrics = true;
      });
    }

    try {
      final bool enabled =
          await biometricSettingService.isEnabled();

      final bool available =
          await biometricAuthService
              .isBiometricAvailable();

      final String name =
          await biometricAuthService
              .getBiometricName();

      final SupabaseClient supabase =
          Supabase.instance.client;

      /*
       * Supabase restores its saved session during
       * Supabase.initialize() in main.dart.
       *
       * If the user used auth.signOut(), this value
       * will be null and biometric login must not
       * be shown.
       */
      final Session? session =
          supabase.auth.currentSession;

      final User? user =
          supabase.auth.currentUser;

      final bool validSavedSession =
          session != null && user != null;

      debugPrint(
        'Biometric enabled: $enabled',
      );

      debugPrint(
        'Biometric available: $available',
      );

      debugPrint(
        'Biometric name: $name',
      );

      debugPrint(
        'Saved Supabase session: '
        '$validSavedSession',
      );

      if (!mounted) {
        return;
      }

      setState(() {
        biometricName = name;
        isBiometricEnabled = enabled;
        isBiometricAvailable = available;
        hasSavedSession = validSavedSession;
        isCheckingBiometrics = false;
      });
    } catch (error, stackTrace) {
      debugPrint(
        'Biometric login check failed: '
        '$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) {
        return;
      }

      setState(() {
        biometricName = 'Biometric';
        isBiometricEnabled = false;
        isBiometricAvailable = false;
        hasSavedSession = false;
        isCheckingBiometrics = false;
      });
    }
  }

  // ==========================================================
  // EMAIL AND PASSWORD LOGIN
  // ==========================================================
  Future<void> loginUser() async {
    if (isLoading || isBiometricLoading) {
      return;
    }

    FocusScope.of(context).unfocus();

    final String email =
        emailController.text.trim();

    final String password =
        passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showMessage(
        'Please enter email and password.',
      );

      return;
    }

    if (!_isValidEmail(email)) {
      _showMessage(
        'Please enter a valid email address.',
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final SupabaseClient supabase =
          Supabase.instance.client;

      final AuthResponse response =
          await supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final User? user =
          response.user;

      final Session? session =
          response.session;

      if (user == null || session == null) {
        throw const AuthException(
          'Login failed. No valid session was created.',
        );
      }

      debugPrint(
        'Logged-in user: ${user.email}',
      );

      debugPrint(
        'Logged-in user ID: ${user.id}',
      );

      /*
       * Verify that Supabase now contains the
       * authenticated session.
       */
      final bool sessionSaved =
          supabase.auth.currentSession != null &&
              supabase.auth.currentUser != null;

      if (!sessionSaved) {
        throw const AuthException(
          'The login session could not be saved.',
        );
      }

      if (!mounted) {
        return;
      }

      setState(() {
        hasSavedSession = true;
      });

      _openMainScreen();
    } on AuthException catch (error) {
      if (!mounted) {
        return;
      }

      _showMessage(
        _getAuthErrorMessage(error),
      );
    } catch (error, stackTrace) {
      debugPrint(
        'Login failed: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) {
        return;
      }

      _showMessage(
        'Login failed. Please try again.',
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // ==========================================================
  // VALIDATE EMAIL
  // ==========================================================
  bool _isValidEmail(
    String email,
  ) {
    final RegExp emailPattern =
        RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    );

    return emailPattern.hasMatch(email);
  }

  // ==========================================================
  // AUTH ERROR MESSAGE
  // ==========================================================
  String _getAuthErrorMessage(
    AuthException error,
  ) {
    final String lowerMessage =
        error.message.toLowerCase();

    if (lowerMessage.contains(
          'invalid login credentials',
        ) ||
        lowerMessage.contains(
          'invalid credentials',
        )) {
      return 'Incorrect email or password.';
    }

    if (lowerMessage.contains(
      'email not confirmed',
    )) {
      return 'Please confirm your email before logging in.';
    }

    if (lowerMessage.contains(
      'network',
    )) {
      return 'Unable to connect. Check your internet connection.';
    }

    if (lowerMessage.contains(
          'too many requests',
        ) ||
        lowerMessage.contains(
          'rate limit',
        )) {
      return 'Too many login attempts. Please wait and try again.';
    }

    return error.message;
  }

  // ==========================================================
  // BIOMETRIC LOGIN
  // ==========================================================
  Future<void> _loginWithBiometrics() async {
    if (isBiometricLoading || isLoading) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      isBiometricLoading = true;
    });

    try {
      final bool enabled =
          await biometricSettingService.isEnabled();

      if (!enabled) {
        if (mounted) {
          setState(() {
            isBiometricEnabled = false;
          });
        }

        throw Exception(
          'Biometric login is disabled. '
          'Enable it from Privacy and Security settings.',
        );
      }

      final bool available =
          await biometricAuthService
              .isBiometricAvailable();

      if (!available) {
        if (mounted) {
          setState(() {
            isBiometricAvailable = false;
          });
        }

        throw Exception(
          '$biometricName is not available. '
          'Check your device biometric settings.',
        );
      }

      final SupabaseClient supabase =
          Supabase.instance.client;

      final Session? savedSession =
          supabase.auth.currentSession;

      final User? savedUser =
          supabase.auth.currentUser;

      if (savedSession == null ||
          savedUser == null) {
        if (mounted) {
          setState(() {
            hasSavedSession = false;
          });
        }

        throw Exception(
          'No saved login session was found. '
          'Log in with email and password first.',
        );
      }

      final bool authenticated =
          await biometricAuthService
              .authenticateForLogin();

      if (!authenticated) {
        throw Exception(
          '$biometricName authentication was '
          'cancelled or unsuccessful.',
        );
      }

      final Session? activeSession =
          supabase.auth.currentSession;

      final User? activeUser =
          supabase.auth.currentUser;

      /*
       * Do not manually refresh the Supabase session here.
       * Supabase refreshes access tokens automatically.
       */
      if (activeSession == null ||
          activeUser == null) {
        throw const AuthException(
          'Your saved login session has expired. '
          'Please log in with email and password.',
        );
      }

      debugPrint(
        'Biometric login successful: '
        '${activeUser.email}',
      );

      if (!mounted) {
        return;
      }

      setState(() {
        hasSavedSession = true;
      });

      _openMainScreen();
    } on AuthException catch (error) {
      debugPrint(
        'Biometric session error: '
        '${error.message}',
      );

      if (!mounted) {
        return;
      }

      setState(() {
        hasSavedSession = false;
      });

      _showMessage(
        '${error.message} '
        'Please log in with email and password.',
      );
    } catch (error, stackTrace) {
      debugPrint(
        'Biometric login error: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) {
        return;
      }

      /*
       * Do not set hasSavedSession to false when
       * the user only cancelled Touch ID or when
       * biometric authentication was unsuccessful.
       */
      final String message =
          error.toString().replaceFirst(
                'Exception: ',
                '',
              );

      _showMessage(message);
    } finally {
      if (mounted) {
        setState(() {
          isBiometricLoading = false;
        });
      }
    }
  }

  // ==========================================================
  // OPEN MAIN SCREEN
  // ==========================================================
  void _openMainScreen() {
    if (!mounted) {
      return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) =>
            const MainScreen(),
      ),
      (
        Route<dynamic> route,
      ) =>
          false,
    );
  }

  // ==========================================================
  // BIOMETRIC ICON
  // ==========================================================
  IconData get _biometricIcon {
    final String name =
        biometricName.toLowerCase();

    if (name.contains('face')) {
      return Icons.face_rounded;
    }

    return Icons.fingerprint_rounded;
  }

  // ==========================================================
  // BIOMETRIC BUTTON
  // ==========================================================
  Widget _buildBiometricButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton.icon(
        onPressed:
            isLoading || isBiometricLoading
                ? null
                : _loginWithBiometrics,
        style: OutlinedButton.styleFrom(
          foregroundColor:
              AppColors.secondary,
          disabledForegroundColor:
              AppColors.textGrey,
          side: BorderSide(
            color: AppColors.secondary
                .withValues(
              alpha: 0.70,
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              16,
            ),
          ),
        ),
        icon: isBiometricLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child:
                    CircularProgressIndicator(
                  strokeWidth: 2,
                  color:
                      AppColors.secondary,
                ),
              )
            : Icon(
                _biometricIcon,
                size: 28,
              ),
        label: Text(
          isBiometricLoading
              ? 'Authenticating...'
              : 'Login with $biometricName',
          style: const TextStyle(
            fontSize: 16,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final Size size =
        MediaQuery.sizeOf(context);

    final bool isSmallScreen =
        size.height < 700;

    final double horizontalPadding =
        size.width < 380
            ? 20
            : 28;

    final bool controlsDisabled =
        isLoading ||
            isBiometricLoading;

    final bool showBiometricButton =
        !isCheckingBiometrics &&
            isBiometricEnabled &&
            isBiometricAvailable &&
            hasSavedSession;

    return PopScope(
      canPop: !controlsDisabled,
      child: Scaffold(
        backgroundColor:
            Theme.of(context)
                .scaffoldBackgroundColor,
        body: AuthBackground(
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior
                        .onDrag,
                padding:
                    EdgeInsets.symmetric(
                  horizontal:
                      horizontalPadding,
                  vertical: 20,
                ),
                child: ConstrainedBox(
                  constraints:
                      const BoxConstraints(
                    maxWidth: 430,
                  ),
                  child: AutofillGroup(
                    child: Column(
                      children: [
                        SizedBox(
                          height:
                              isSmallScreen
                                  ? 10
                                  : 35,
                        ),

                        AuthHeader(
                          icon:
                              Icons
                                  .bolt_rounded,
                          title:
                              'Welcome Back',
                          subtitle:
                              'Login to continue your focus journey',
                          isSmallScreen:
                              isSmallScreen,
                        ),

                        SizedBox(
                          height:
                              isSmallScreen
                                  ? 30
                                  : 45,
                        ),

                        AuthTextField(
                          controller:
                              emailController,
                          hintText:
                              'Email address',
                          icon:
                              Icons
                                  .email_outlined,
                          keyboardType:
                              TextInputType
                                  .emailAddress,
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        AuthTextField(
                          controller:
                              passwordController,
                          hintText:
                              'Password',
                          icon:
                              Icons
                                  .lock_outline,
                          obscureText:
                              hidePassword,
                          suffixIcon:
                              IconButton(
                            onPressed:
                                controlsDisabled
                                    ? null
                                    : () {
                                        setState(
                                          () {
                                            hidePassword =
                                                !hidePassword;
                                          },
                                        );
                                      },
                            icon: Icon(
                              hidePassword
                                  ? Icons
                                      .visibility_off_outlined
                                  : Icons
                                      .visibility_outlined,
                              color:
                                  AppColors.textGrey,
                            ),
                          ),
                        ),

                        Align(
                          alignment:
                              Alignment.centerRight,
                          child: TextButton(
                            onPressed:
                                controlsDisabled
                                    ? null
                                    : () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute<void>(
                                            builder:
                                                (_) =>
                                                    const ForgotPasswordScreen(),
                                          ),
                                        );
                                      },
                            child: const Text(
                              'Forgot Password?',
                              style: TextStyle(
                                color:
                                    AppColors.secondary,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        AuthButton(
                          title: isLoading
                              ? 'Logging in...'
                              : 'Login',
                          onPressed:
                              controlsDisabled
                                  ? null
                                  : loginUser,
                        ),

                        /*
                         * The biometric button is displayed only
                         * when all four conditions are true:
                         *
                         * 1. Biometric checking is complete.
                         * 2. Biometric login is enabled.
                         * 3. Biometrics are available.
                         * 4. A Supabase session is still saved.
                         */
                        if (showBiometricButton) ...[
                          const SizedBox(
                            height: 18,
                          ),
                          _buildBiometricButton(),
                        ],

                        if (isCheckingBiometrics) ...[
                          const SizedBox(
                            height: 18,
                          ),
                          const SizedBox(
                            width: 22,
                            height: 22,
                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          ),
                        ],

                        /*
                         * Biometric login can be enabled in
                         * settings, but it cannot be used after
                         * the user performs a complete sign out.
                         */
                        if (!isCheckingBiometrics &&
                            isBiometricEnabled &&
                            isBiometricAvailable &&
                            !hasSavedSession) ...[
                          const SizedBox(
                            height: 14,
                          ),
                          const Text(
                            'Log in normally first to create a '
                            'new biometric login session.',
                            textAlign:
                                TextAlign.center,
                            style: TextStyle(
                              color:
                                  AppColors.textGrey,
                              fontSize: 12,
                            ),
                          ),
                        ],

                        SizedBox(
                          height:
                              isSmallScreen
                                  ? 26
                                  : 38,
                        ),

                        const AuthDivider(),

                        const SizedBox(
                          height: 24,
                        ),

                        const SocialLoginSection(),

                        SizedBox(
                          height:
                              isSmallScreen
                                  ? 25
                                  : 40,
                        ),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            const Flexible(
                              child: Text(
                                'Don’t have an account?',
                                style: TextStyle(
                                  color:
                                      AppColors.textGrey,
                                ),
                              ),
                            ),

                            TextButton(
                              onPressed:
                                  controlsDisabled
                                      ? null
                                      : () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute<void>(
                                              builder:
                                                  (_) =>
                                                      const SignupScreen(),
                                            ),
                                          );
                                        },
                              child: const Text(
                                'Sign Up',
                                style: TextStyle(
                                  color:
                                      AppColors.secondary,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
=======

import '../theme/app_colors.dart';
import '../widgets/Auth/auth_background.dart';
import '../widgets/auth/auth_button.dart';
import '../widgets/auth/auth_divider.dart';
import '../widgets/auth/auth_header.dart';
import'../widgets/Auth/auth_text_field.dart';
import '../widgets/auth/social_login_section.dart';
import 'forgot_password_screen.dart';
import 'signup_screen.dart';
import '../main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;

  void loginUser() {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter email and password"),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const MainScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final bool isSmallScreen = size.height < 700;
    final double horizontalPadding = size.width < 380 ? 20 : 28;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: AuthBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Column(
                  children: [
                    SizedBox(height: isSmallScreen ? 10 : 35),

                    AuthHeader(
                      icon: Icons.bolt_rounded,
                      title: "Welcome Back",
                      subtitle: "Login to continue your focus journey",
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: isSmallScreen ? 30 : 45),

                    AuthTextField(
                      controller: emailController,
                      hintText: "Email address",
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 18),

                    AuthTextField(
                      controller: passwordController,
                      hintText: "Password",
                      icon: Icons.lock_outline,
                      obscureText: hidePassword,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            hidePassword = !hidePassword;
                          });
                        },
                        icon: Icon(
                          hidePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ForgotPasswordScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    AuthButton(
                      title: "Login",
                      onPressed: loginUser,
                    ),

                    SizedBox(height: isSmallScreen ? 26 : 38),

                    const AuthDivider(),

                    const SizedBox(height: 24),

                    const SocialLoginSection(),

                    SizedBox(height: isSmallScreen ? 25 : 40),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Don’t have an account?",
                          style: TextStyle(color: AppColors.textGrey),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SignupScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Sign Up",
                            style: TextStyle(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}