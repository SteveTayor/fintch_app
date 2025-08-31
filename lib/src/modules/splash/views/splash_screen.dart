import "dart:async";
import "dart:math";
// import "package:flutter/material.dart";
// import "package:flutter_riverpod/flutter_riverpod.dart";

// import "../../../configs/app_assets.dart";
// import "../../../configs/theme/app_colors.dart";
// import "../../../reuseable/components/app_scaffold.dart";
// import "../../../reuseable/components/app_svg_image.dart";

// import "../providers/splash_provider.dart";

// class SplashScreen extends ConsumerStatefulWidget {
//   static const routeName = "/";
//   // static const routeName = "/splash";
//   const SplashScreen({super.key});

//   @override
//   ConsumerState<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends ConsumerState<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ref.read(splashProvider).goToNextPage();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AppScaffold(
//       backgroundColor: AppColors.primary,
//       body: Center(
//         child: AppSvgImage(
//           AppAssets.whiteTradelendaFullLogo,
//           width: 150,
//           height: 50,
//         ),
//       ),
//     );
//   }
// }

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/app_assets.dart";
import "../../../configs/theme/app_colors.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../../../reuseable/components/app_svg_image.dart";

import "../providers/splash_provider.dart";

class SplashScreen extends ConsumerStatefulWidget {
  static const routeName = "/";
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _bounceController;
  late AnimationController _dropletController;

  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _bounceAnimation;
  late Animation<double> _dropletAnimation;

  @override
  void initState() {
    super.initState();

    // Main animation controller
    _mainController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    // Bounce effect controller
    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Droplet effect controller
    _dropletController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    // Scale animation (zoom in effect)
    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
      ),
    );

    // Fade animation
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeIn),
      ),
    );

    // Slide animation (from top)
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, -2.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.2, 0.8, curve: Curves.bounceOut),
      ),
    );

    // Bounce animation
    _bounceAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(
      CurvedAnimation(
        parent: _bounceController,
        curve: Curves.elasticOut,
      ),
    );

    // Droplet animation
    _dropletAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _dropletController,
        curve: Curves.easeInOut,
      ),
    );

    // Start animations
    _startAnimations();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(splashProvider).goToNextPage();
    });
  }

  void _startAnimations() async {
    // Start main animation
    unawaited(_mainController.forward());

    // Start bounce animation after a delay
    await Future.delayed(const Duration(milliseconds: 600));
    unawaited(_bounceController.forward().then((_) {
      _bounceController.reverse();
    }));

    // Start droplet animation
    await Future.delayed(const Duration(milliseconds: 200));
    unawaited(_dropletController.repeat());
  }

  @override
  void dispose() {
    _mainController.dispose();
    _bounceController.dispose();
    _dropletController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          // Floating water droplets
          ...List.generate(8, (index) {
            return AnimatedBuilder(
              animation: _dropletAnimation,
              builder: (context, child) {
                final double offsetX = (index * 60.0) - 240.0;
                final double baseY = (index.isEven ? -100.0 : 100.0);
                final double animatedY = baseY +
                    (50.0 * sin(_dropletAnimation.value * 2 * pi + index));

                final double scale =
                    0.8 + 0.4 * sin(_dropletAnimation.value * pi + index);

                return Positioned(
                  left: MediaQuery.of(context).size.width / 2 + offsetX,
                  top: MediaQuery.of(context).size.height / 2 + animatedY,
                  child: Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 20 + (index % 3) * 10,
                      height: 20 + (index % 3) * 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.1),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: .3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.05),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }),

          // Additional floating droplets with different timing
          ...List.generate(6, (index) {
            return AnimatedBuilder(
              animation: _dropletAnimation,
              builder: (context, child) {
                final double offsetX = (index * 80.0) - 200.0;
                final double baseY = (index.isEven ? 80.0 : -80.0);
                final double animatedY = baseY +
                    (40.0 *
                        sin(_dropletAnimation.value * 1.5 * pi + index + pi));

                final double scale =
                    0.6 + 0.3 * cos(_dropletAnimation.value * 1.8 * pi + index);

                return Positioned(
                  left: MediaQuery.of(context).size.width / 2 + offsetX,
                  top: MediaQuery.of(context).size.height / 2 + animatedY,
                  child: Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 15 + (index % 2) * 8,
                      height: 15 + (index % 2) * 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Colors.white.withOpacity(0.15),
                            Colors.white.withOpacity(0.05),
                          ],
                        ),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                          width: 0.6,
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }),

          // Main logo with animations
          Center(
            child: AnimatedBuilder(
              animation: Listenable.merge([
                _mainController,
                _bounceController,
              ]),
              builder: (context, child) {
                return SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Transform.scale(
                      scale: _scaleAnimation.value * _bounceAnimation.value,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: AppSvgImage(
                          AppAssets.whiteTradelendaFullLogo,
                          width: 150,
                          height: 50,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Alternative simpler version if you prefer less effects
class SimpleSplashScreen extends ConsumerStatefulWidget {
  static const routeName = "/simple";
  const SimpleSplashScreen({super.key});

  @override
  ConsumerState<SimpleSplashScreen> createState() => _SimpleSplashScreenState();
}

class _SimpleSplashScreenState extends ConsumerState<SimpleSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _controller.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(splashProvider).goToNextPage();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return FadeTransition(
              opacity: _fadeAnimation,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: AppSvgImage(
                  AppAssets.whiteTradelendaFullLogo,
                  width: 150,
                  height: 50,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
