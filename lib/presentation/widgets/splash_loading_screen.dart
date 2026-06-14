import 'package:flutter/material.dart';
import 'dart:math' as math;

class SplashLoadingScreen extends StatefulWidget {
  final Widget? destination;
  final Duration loadingDuration;
  final String? message;

  const SplashLoadingScreen({
    super.key,
    this.destination,
    this.loadingDuration = const Duration(seconds: 3),
    this.message,
  });

  @override
  State<SplashLoadingScreen> createState() => _SplashLoadingScreenState();
}

class _SplashLoadingScreenState extends State<SplashLoadingScreen>
    with TickerProviderStateMixin {
  // Controller untuk rotasi gambar kupon
  late final AnimationController _rotationCtrl;

  // Controller untuk fade-in saat screen pertama muncul
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeIn;

  // Controller untuk animasi titik-titik "Loading..."
  late final AnimationController _dotsCtrl;

  // Controller untuk efek pulse/glow
  late final AnimationController _pulseCtrl;
  late final Animation<double> _pulseAnim;

  // Jumlah titik saat ini (1, 2, atau 3)
  int _dotCount = 1;

  @override
  void initState() {
    super.initState();

    // ── Rotasi kupon ────────────────────────────────────────────────────────
    _rotationCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();

    // ── Fade-in screen ──────────────────────────────────────────────────────
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _fadeIn = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);

    // ── Pulse/glow animation ────────────────────────────────────────────────
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.15, end: 0.35).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );

    // ── Animasi titik-titik (setiap 500ms ganti jumlah titik) ───────────────
    _dotsCtrl =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 500),
        )..addStatusListener((status) {
          if (status == AnimationStatus.completed) {
            if (!mounted) return;
            setState(() {
              _dotCount = (_dotCount % 3) + 1; // 1 → 2 → 3 → 1 → ...
            });
            _dotsCtrl.forward(from: 0);
          }
        });
    _dotsCtrl.forward();

    // ── Navigasi otomatis ke destination ───────────────────────────────────
    if (widget.destination != null) {
      Future.delayed(widget.loadingDuration, () {
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                widget.destination!,
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) =>
                    FadeTransition(opacity: animation, child: child),
            transitionDuration: const Duration(milliseconds: 600),
          ),
        );
      });
    }
  }

  @override
  void dispose() {
    _rotationCtrl.dispose();
    _fadeCtrl.dispose();
    _dotsCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  // Membangun string titik sesuai _dotCount
  String get _dots => '.' * _dotCount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6C3EE8),
      body: FadeTransition(
        opacity: _fadeIn,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ── Gambar kupon berputar dengan glow effect ─────────────────
              AnimatedBuilder(
                animation: Listenable.merge([_rotationCtrl, _pulseCtrl]),
                builder: (context, child) {
                  return Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withValues(alpha: _pulseAnim.value),
                          blurRadius: 40,
                          spreadRadius: 8,
                        ),
                        BoxShadow(
                          color: const Color(0xFF9B6FF5).withValues(alpha: _pulseAnim.value * 0.8),
                          blurRadius: 60,
                          spreadRadius: 15,
                        ),
                      ],
                    ),
                    child: Transform.rotate(
                      angle: _rotationCtrl.value * 2 * math.pi,
                      child: child,
                    ),
                  );
                },
                child: Image.asset(
                  'assets/images/kupon.png',
                  width: 120,
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 40),

              // ── Teks "Loading..." dengan titik animasi ────────────────────
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Loading',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Inter',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.none,
                      letterSpacing: 0.5,
                    ),
                  ),
                  // Kotak lebar tetap agar teks tidak bergeser saat titik berubah
                  SizedBox(
                    width: 30,
                    child: Text(
                      _dots,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Inter',
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.none,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),

              // ── Pesan tambahan opsional ───────────────────────────────────
              if (widget.message != null) ...[
                const SizedBox(height: 12),
                Text(
                  widget.message!,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontFamily: 'Inter',
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    decoration: TextDecoration.none,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
