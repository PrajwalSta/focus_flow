import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:supabase_flutter/supabase_flutter.dart';
=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

import '../theme/app_colors.dart';
import '../widgets/auth/auth_background.dart';
import '../widgets/auth/auth_button.dart';
import '../widgets/auth/auth_header.dart';
<<<<<<< HEAD
import '../widgets/auth/auth_text_field.dart';
import 'verify_reset_otp_screen.dart';
=======
import'../widgets/Auth/auth_text_field.dart';
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
<<<<<<< HEAD
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {
  final TextEditingController emailController =
      TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  Future<void> sendResetCode() async {
    final String email =
        emailController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter your email address',
          ),
=======
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController emailController = TextEditingController();

  void sendResetCode() {
    if (emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter your email address"),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        ),
      );
      return;
    }

<<<<<<< HEAD
    if (!email.contains('@') ||
        !email.contains('.')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter a valid email address',
          ),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await Supabase.instance.client.auth
          .resetPasswordForEmail(email);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Verification code sent to your email.',
          ),
        ),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              VerifyResetOtpScreen(
            email: email,
          ),
        ),
      );
    } on AuthException catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.message),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to send verification code.\n$error',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
=======
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Password reset code sent"),
      ),
    );

    Navigator.pop(context);
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final Size size =
        MediaQuery.of(context).size;

    final bool isSmallScreen =
        size.height < 700;

    final double horizontalPadding =
        size.width < 380 ? 20 : 28;

    return Scaffold(
      backgroundColor:
          Theme.of(context)
              .scaffoldBackgroundColor,
=======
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
              padding: EdgeInsets.symmetric(
<<<<<<< HEAD
                horizontal:
                    horizontalPadding,
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints:
                    const BoxConstraints(
                  maxWidth: 430,
                ),
                child: Column(
                  children: [
                    Align(
                      alignment:
                          Alignment.centerLeft,
                      child: IconButton(
                        onPressed: isLoading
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
=======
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
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                        ),
                      ),
                    ),

                    AuthHeader(
<<<<<<< HEAD
                      icon:
                          Icons.lock_reset_rounded,
                      title:
                          'Forgot Password',
                      subtitle:
                          'Enter your email address and we will send a 6-digit verification code.',
                      isSmallScreen:
                          isSmallScreen,
                    ),

                    SizedBox(
                      height: isSmallScreen
                          ? 35
                          : 55,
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
                      height: 30,
                    ),

                    AuthButton(
                      title: isLoading
                          ? 'Sending...'
                          : 'Send Verification Code',
                      onPressed: isLoading
                          ? null
                          : sendResetCode,
                    ),

                    const SizedBox(
                      height: 28,
                    ),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,
                      children: [
                        const Text(
                          'Remember your password?',
                          style: TextStyle(
                            color: AppColors
                                .textGrey,
                          ),
                        ),
                        TextButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  Navigator.pop(
                                    context,
                                  );
                                },
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: AppColors
                                  .secondary,
                              fontWeight:
                                  FontWeight
                                      .bold,
=======
                      icon: Icons.lock_reset_rounded,
                      title: "Forgot Password",
                      subtitle:
                          "Enter your email address and we’ll send you a reset code",
                      isSmallScreen: isSmallScreen,
                    ),

                    SizedBox(height: isSmallScreen ? 35 : 55),

                    AuthTextField(
                      controller: emailController,
                      hintText: "Email address",
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 30),

                    AuthButton(
                      title: "Send Reset Code",
                      onPressed: sendResetCode,
                    ),

                    const SizedBox(height: 28),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Remember your password?",
                          style: TextStyle(color: AppColors.textGrey),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            "Login",
                            style: TextStyle(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.bold,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}