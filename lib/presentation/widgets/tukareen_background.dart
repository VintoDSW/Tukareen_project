import 'package:flutter/material.dart';

/// A reusable background widget that renders the Tukareen app's signature
/// multi-layered mesh gradient natively using Dart/Flutter.
///
/// Produces a fresh, light pastel mesh gradient with:
///   - Soft lavender-purple along the left side
///   - Warm golden-peach highlights on the right
///   - Bright white blending in the center
///   - No dark or muddy areas – always light and airy
///
/// Usage:
/// ```dart
/// Stack(
///   children: [
///     const TukareenBackground(),
///     // ... your content widgets
///   ],
/// )
/// ```
class TukareenBackground extends StatelessWidget {
  const TukareenBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        // Pure white base – ensures no dark patches anywhere
        color: Colors.white,
        child: Stack(
          children: [
            // ── Layer 1: Left-side lavender wash ────────────────────────
            // Continuous soft purple running down the entire left edge
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      const Color(0xFFD4BBF7).withValues(alpha: 0.70),
                      const Color(0xFFE4D4FA).withValues(alpha: 0.30),
                      const Color(0xFFFFFFFF).withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.30, 0.60],
                  ),
                ),
              ),
            ),

            // ── Layer 2: Top-left purple corner ─────────────────────────
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(-1.0, -1.0),
                    radius: 1.2,
                    colors: [
                      const Color(0xFFC4A0F0).withValues(alpha: 0.85),
                      const Color(0xFFD4B8F5).withValues(alpha: 0.50),
                      const Color(0xFFE8D8FA).withValues(alpha: 0.18),
                      const Color(0xFFFFFFFF).withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.25, 0.50, 0.80],
                  ),
                ),
              ),
            ),

            // ── Layer 3: Top-right warm golden-peach ────────────────────
            // More vivid yellow-peach warmth
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(1.0, -0.65),
                    radius: 1.3,
                    colors: [
                      const Color(0xFFFADFA0).withValues(alpha: 0.80),
                      const Color(0xFFFCE8B8).withValues(alpha: 0.50),
                      const Color(0xFFFEF2D8).withValues(alpha: 0.20),
                      const Color(0xFFFFFFFF).withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.25, 0.50, 0.80],
                  ),
                ),
              ),
            ),

            // ── Layer 4: Center-left purple bloom ───────────────────────
            // The prominent purple blob visible around mid-screen
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(-0.55, 0.15),
                    radius: 0.85,
                    colors: [
                      const Color(0xFFBE98EC).withValues(alpha: 0.80),
                      const Color(0xFFD0B4F3).withValues(alpha: 0.45),
                      const Color(0xFFE4D0F8).withValues(alpha: 0.15),
                      const Color(0xFFFFFFFF).withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.25, 0.50, 0.78],
                  ),
                ),
              ),
            ),

            // ── Layer 5: Center bright white ────────────────────────────
            // Clean white area where purple and peach meet
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.15, -0.10),
                    radius: 0.85,
                    colors: [
                      Colors.white.withValues(alpha: 0.90),
                      Colors.white.withValues(alpha: 0.50),
                      const Color(0xFFFFFFFF).withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.35, 0.75],
                  ),
                ),
              ),
            ),

            // ── Layer 6: Bottom-left soft purple ────────────────────────
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(-0.85, 0.85),
                    radius: 0.95,
                    colors: [
                      const Color(0xFFD0B4F3).withValues(alpha: 0.55),
                      const Color(0xFFE0CCF7).withValues(alpha: 0.28),
                      const Color(0xFFFFFFFF).withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.35, 0.72],
                  ),
                ),
              ),
            ),

            // ── Layer 7: Bottom-right warm golden glow ──────────────────
            // Vivid golden-peach in the lower right
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.85, 0.60),
                    radius: 1.0,
                    colors: [
                      const Color(0xFFFADFA0).withValues(alpha: 0.60),
                      const Color(0xFFFCE8B8).withValues(alpha: 0.30),
                      const Color(0xFFFFFFFF).withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.35, 0.72],
                  ),
                ),
              ),
            ),

            // ── Layer 8: Bottom-center white wash ───────────────────────
            // Keeps the lower-center area clean and light
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0.0, 0.75),
                    radius: 0.75,
                    colors: [
                      Colors.white.withValues(alpha: 0.80),
                      Colors.white.withValues(alpha: 0.40),
                      const Color(0xFFFFFFFF).withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.35, 0.70],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
