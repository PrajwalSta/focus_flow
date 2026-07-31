import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:supabase_flutter/supabase_flutter.dart';

import '../main_screen.dart';
import '../theme/app_colors.dart';
import '../widgets/auth/auth_background.dart';
import '../widgets/auth/auth_button.dart';
import '../widgets/auth/auth_header.dart';
import '../widgets/auth/auth_text_field.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({
    super.key,
  });

  @override
  State<SignupScreen> createState() {
    return _SignupScreenState();
  }
}

class _SignupScreenState
    extends State<SignupScreen> {
  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool hidePassword = true;
  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  Future<void> createAccount() async {
    final String name =
        nameController.text.trim();

    final String email =
        emailController.text.trim();

    final String password =
        passwordController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'Please complete all fields.',
            ),
          ),
        );

      return;
    }

    if (!_isValidEmail(email)) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'Please enter a valid email address.',
            ),
          ),
        );

      return;
    }

    if (password.length < 6) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'Password must be at least 6 characters.',
            ),
          ),
        );

      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      isLoading = true;
    });

    try {
      final AuthResponse response =
          await Supabase.instance.client.auth.signUp(
        email: email,
        password: password,
        data: <String, dynamic>{
          'full_name': name,
        },
      );

      final User? user =
          response.user;

      if (user == null) {
        throw const AuthException(
          'Account could not be created.',
        );
      }

      debugPrint(
        'Created user: ${user.email}',
      );

      debugPrint(
        'Created user ID: ${user.id}',
      );

      debugPrint(
        'Signup session available: '
        '${response.session != null}',
      );

      if (!mounted) {
        return;
      }

      /*
       * Email confirmation is enabled.
       *
       * Supabase creates the user but does not
       * return an authenticated session.
       */
      if (response.session == null) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text(
                'Account created. Check your email to confirm your account, then log in.',
              ),
              behavior:
                  SnackBarBehavior.floating,
            ),
          );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute<void>(
            builder: (_) =>
                const LoginScreen(),
          ),
          (Route<dynamic> route) =>
              false,
        );

        return;
      }

      /*
       * Email confirmation is disabled.
       *
       * Supabase already signed the new user in.
       * Do not call auth.signOut().
       */
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'Account created successfully.',
            ),
            behavior:
                SnackBarBehavior.floating,
          ),
        );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute<void>(
          builder: (_) =>
              const MainScreen(),
        ),
        (Route<dynamic> route) =>
            false,
      );
    } on AuthException catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              _mapAuthError(error),
            ),
            behavior:
                SnackBarBehavior.floating,
          ),
        );
    } catch (error, stackTrace) {
      debugPrint(
        'Sign-up failed: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              'Sign-up failed: $error',
            ),
            behavior:
                SnackBarBehavior.floating,
          ),
        );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  bool _isValidEmail(
    String email,
  ) {
    final RegExp emailPattern =
        RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    );

    return emailPattern.hasMatch(email);
  }

  String _mapAuthError(
    AuthException error,
  ) {
    final String message =
        error.message.toLowerCase();

    if (message.contains(
      'already registered',
    )) {
      return 'An account already exists for this email.';
    }

    if (message.contains(
      'invalid email',
    )) {
      return 'Please enter a valid email address.';
    }

    if (message.contains(
      'password',
    )) {
      return 'The password does not meet the required rules.';
    }

    if (message.contains(
          'network',
        ) ||
        message.contains(
          'socket',
        )) {
      return 'Unable to connect. Check your internet connection.';
    }

    return error.message;
  }

  void _openLoginScreen() {
    if (isLoading) {
=======

import '../theme/app_colors.dart';
import '../widgets/Auth/auth_background.dart';
import '../widgets/Auth/auth_button.dart';
import '../widgets/Auth/auth_header.dart';
import '../widgets/Auth/auth_text_field.dart';
import '../home/home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;

  void createAccount() {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please complete all fields"),
        ),
      );
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      return;
    }

    Navigator.pushReplacement(
      context,
<<<<<<< HEAD
      MaterialPageRoute<void>(
        builder: (_) =>
            const LoginScreen(),
=======
      MaterialPageRoute(
        builder: (_) => const HomeScreen(),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      ),
    );
  }

  @override
<<<<<<< HEAD
  Widget build(
    BuildContext context,
  ) {
    final Size size =
        MediaQuery.of(context).size;

    final bool isSmallScreen =
        size.height < 700;

    final double horizontalPadding =
        size.width < 380
            ? 20
            : 28;

    return Scaffold(
      backgroundColor:
          Theme.of(context)
              .scaffoldBackgroundColor,
=======
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final bool isSmallScreen = size.height < 700;
    final double horizontalPadding = size.width < 380 ? 20 : 28;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      body: AuthBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
<<<<<<< HEAD
              physics:
                  const BouncingScrollPhysics(),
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
                      Align(
                        alignment:
                            Alignment.centerLeft,
                        child: IconButton(
                          onPressed:
                              isLoading
                                  ? null
                                  : () {
                                      Navigator.pop(
                                        context,
                                      );
                                    },
                          icon: const Icon(
                            Icons
                                .arrow_back_ios_new_rounded,
                            color:
                                AppColors.textWhite,
                          ),
                        ),
                      ),

                      AuthHeader(
                        icon: Icons
                            .person_add_alt_1_rounded,
                        title:
                            'Create Account',
                        subtitle:
                            'Sign up to start your focus journey',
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
                            nameController,
                        hintText:
                            'Full name',
                        icon:
                            Icons.person_outline,
                      ),

                      const SizedBox(
                        height: 18,
                      ),

                      AuthTextField(
                        controller:
                            emailController,
                        hintText:
                            'Email address',
                        icon:
                            Icons.email_outlined,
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
                            Icons.lock_outline,
                        obscureText:
                            hidePassword,
                        suffixIcon:
                            IconButton(
                          onPressed:
                              isLoading
                                  ? null
                                  : () {
                                      setState(() {
                                        hidePassword =
                                            !hidePassword;
                                      });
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

                      const SizedBox(
                        height: 28,
                      ),

                      AuthButton(
                        title:
                            isLoading
                                ? 'Creating account...'
                                : 'Sign Up',
                        onPressed:
                            isLoading
                                ? null
                                : createAccount,
                      ),

                      const SizedBox(
                        height: 28,
                      ),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          const Flexible(
                            child: Text(
                              'Already have an account?',
                              style: TextStyle(
                                color:
                                    AppColors.textGrey,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed:
                                isLoading
                                    ? null
                                    : _openLoginScreen,
                            child:
                                const Text(
                              'Login',
                              style:
                                  TextStyle(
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
=======
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: AppColors.textWhite,
                        ),
                      ),
                    ),

                    AuthHeader(
                      icon: Icons.person_add_alt_1_rounded,
                      title: "Create Account",
                      subtitle: "Sign up to start your focus journey",
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: isSmallScreen ? 30 : 45),

                    AuthTextField(
                      controller: nameController,
                      hintText: "Full name",
                      icon: Icons.person_outline,
                    ),

                    const SizedBox(height: 18),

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

                    const SizedBox(height: 28),

                    AuthButton(
                      title: "Sign Up",
                      onPressed: createAccount,
                    ),

                    const SizedBox(height: 28),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Already have an account?",
                          style: TextStyle(color: AppColors.textGrey),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            "Login",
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