import 'package:flutter/material.dart';
import 'welcome/welcome_screen.dart';
import '../widgets/tukareen_background.dart';

class TukareenSplashScreen extends StatefulWidget {
  const TukareenSplashScreen({super.key});

  @override
  State<TukareenSplashScreen> createState() => _TukareenSplashScreenState();
}

class _TukareenSplashScreenState extends State<TukareenSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _positionAnim;
  late Animation<double> _opacityAnim;

  @override
  void initState() {
    super.initState();

    // Total duration: slower & smoother
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    // Position animation: 3 bounces, 3rd bounce launches up and away
    _positionAnim = TweenSequence<double>([
      // === Bounce 1 ===
      // Drop down
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 45.0)
            .chain(CurveTween(curve: Curves.easeInQuad)),
        weight: 10,
      ),
      // Rise up
      TweenSequenceItem(
        tween: Tween(begin: 45.0, end: -55.0)
            .chain(CurveTween(curve: Curves.easeOutQuad)),
        weight: 12,
      ),

      // === Bounce 2 ===
      // Drop down (smaller)
      TweenSequenceItem(
        tween: Tween(begin: -55.0, end: 28.0)
            .chain(CurveTween(curve: Curves.easeInQuad)),
        weight: 10,
      ),
      // Rise up
      TweenSequenceItem(
        tween: Tween(begin: 28.0, end: -35.0)
            .chain(CurveTween(curve: Curves.easeOutQuad)),
        weight: 12,
      ),

      // === Bounce 3 ===
      // Drop down (smallest)
      TweenSequenceItem(
        tween: Tween(begin: -35.0, end: 15.0)
            .chain(CurveTween(curve: Curves.easeInQuad)),
        weight: 10,
      ),
      // Launch up and fly away!
      TweenSequenceItem(
        tween: Tween(begin: 15.0, end: -800.0)
            .chain(CurveTween(curve: Curves.easeInCubic)),
        weight: 46,
      ),
    ]).animate(_controller);

    // Opacity: fully visible until the 3rd bounce launch, then fade out
    // The launch starts at weight 54/100 = 0.54, fade starts a bit after
    _opacityAnim = TweenSequence<double>([
      // Stay fully visible during bounces 1-3
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.0),
        weight: 62,
      ),
      // Fade out as logo flies up
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 38,
      ),
    ]).animate(_controller);

    _startSequence();
  }

  void _startSequence() async {
    // Small delay before animation starts
    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;

    await _controller.forward().orCancel.catchError((_) {});
    if (!mounted) return;

    // Navigate immediately after animation ends
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const WelcomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const TukareenBackground(),
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Opacity(
                  opacity: _opacityAnim.value.clamp(0.0, 1.0),
                  child: Transform.translate(
                    offset: Offset(0, _positionAnim.value),
                    child: child,
                  ),
                );
              },
              child: Image.asset(
                'assets/images/logo_tukareen.png',
                width: 220,
                height: 220,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
