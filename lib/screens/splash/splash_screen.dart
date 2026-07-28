import 'dart:async';

import 'package:flutter/material.dart';

import '../auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback? onDone;

  const SplashScreen({
    super.key,
    this.onDone,
  });

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _fadeAnimation;

  late final Animation<double> _scaleAnimation;

  Timer? _navigationTimer;

  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 800,
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.4,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    _controller.forward();

    _navigationTimer = Timer(
      const Duration(
        seconds: 3,
      ),
      _openLoginScreen,
    );
  }

  // ==========================================================
  // OPEN LOGIN SCREEN
  // ==========================================================
  void _openLoginScreen() {
    if (!mounted || _isNavigating) {
      return;
    }

    _isNavigating = true;

    /*
     * This optional callback can still be used
     * during testing or when SplashScreen is
     * controlled by another parent widget.
     */
    if (widget.onDone != null) {
      widget.onDone!();

      return;
    }

    /*
     * Always open LoginScreen after startup or
     * refresh.
     *
     * Do not call Supabase signOut here. Keeping
     * the Supabase session allows the biometric
     * login button to unlock the saved account.
     */
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        settings: const RouteSettings(
          name: '/login',
        ),
        builder: (_) =>
            const LoginScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();

    _controller.dispose();

    super.dispose();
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
      body: Stack(
        children: [
          Positioned(
            top: 120,
            left: 80,
            child: _glowCircle(
              280,
              const Color(
                0x807C5CFC,
              ),
            ),
          ),

          Positioned(
            bottom: 140,
            right: 60,
            child: _glowCircle(
              200,
              const Color(
                0x300ECDD7,
              ),
            ),
          ),

          Center(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity:
                      _fadeAnimation,
                  child: ScaleTransition(
                    scale:
                        _scaleAnimation,
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration:
                          BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(
                          24,
                        ),
                        gradient:
                            const LinearGradient(
                          colors: [
                            Color(
                              0xFF1E1445,
                            ),
                            Color(
                              0xFF2A1B6B,
                            ),
                          ],
                        ),
                        boxShadow:
                            const [
                          BoxShadow(
                            color:
                                Color(
                              0x557C5CFC,
                            ),
                            blurRadius:
                                30,
                          ),
                        ],
                      ),
                      child:
                          const Icon(
                        Icons
                            .hourglass_bottom,
                        color:
                            Colors.white,
                        size: 40,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                Text(
                  'FocusFlow',
                  style:
                      theme
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                            fontSize: 28,
                            fontWeight:
                                FontWeight.bold,
                          ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(
                  'Smart Life Scheduler',
                  style:
                      theme
                          .textTheme
                          .bodySmall
                          ?.copyWith(
                            fontSize: 10,
                            letterSpacing: 2,
                            color:
                                Colors.grey,
                          ),
                ),

                const SizedBox(
                  height: 40,
                ),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children:
                      List.generate(
                    3,
                    (
                      int index,
                    ) {
                      return AnimatedContainer(
                        duration:
                            const Duration(
                          milliseconds:
                              500,
                        ),
                        margin:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 3,
                        ),
                        width: 6,
                        height: 6,
                        decoration:
                            BoxDecoration(
                          color:
                              Colors
                                  .deepPurple
                                  .withValues(
                            alpha: 0.7,
                          ),
                          shape:
                              BoxShape.circle,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _glowCircle(
    double size,
    Color color,
  ) {
    return Container(
      width: size,
      height: size,
      decoration:
          BoxDecoration(
        shape:
            BoxShape.circle,
        gradient:
            RadialGradient(
          colors: [
            color,
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}