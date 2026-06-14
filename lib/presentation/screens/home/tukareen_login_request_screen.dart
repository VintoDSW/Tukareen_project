import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_background.dart';
import 'tukareen_login_screen.dart';
import 'tukareen_register_screen.dart';

/// ──────────────────────────────────────────────────────────────────────────────
/// TukareenLoginRequestScreen
///
/// Displays a "not logged in" page prompting the user to Login or Register.
/// ──────────────────────────────────────────────────────────────────────────────
class TukareenLoginRequestScreen extends StatefulWidget {
  const TukareenLoginRequestScreen({super.key});

  @override
  State<TukareenLoginRequestScreen> createState() => _TukareenLoginRequestScreenState();
}

class _TukareenLoginRequestScreenState extends State<TukareenLoginRequestScreen> {
  // ── Color Palette ──────────────────────────────────────────────────────────
  static const Color _purplePrimary = Color(0xFF7A45E5);
  static const Color _orangeAccent = Color(0xFFF99B1C);
  static const Color _textDark = Color(0xFF1A1A2E);

  late Timer _randomTimer;
  final Random _random = Random();

  double dx1 = 0, dy1 = 0;
  double dx2 = 0, dy2 = 0;
  double dx3 = 0, dy3 = 0;

  @override
  void initState() {
    super.initState();
    _randomTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      _generateRandomOffsets();
    });
    Future.delayed(const Duration(milliseconds: 100), _generateRandomOffsets);
  }

  void _generateRandomOffsets() {
    if (!mounted) return;
    setState(() {
      dx1 = _random.nextDouble() * 30 - 15;
      dy1 = _random.nextDouble() * 30 - 15;
      dx2 = _random.nextDouble() * 30 - 15;
      dy2 = _random.nextDouble() * 30 - 15;
      // Main profile image moves slightly less for a grounded parallax feel
      dx3 = _random.nextDouble() * 16 - 8;
      dy3 = _random.nextDouble() * 16 - 8;
    });
  }

  @override
  void dispose() {
    _randomTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double horizontalPadding =
        screenWidth > 600 ? screenWidth * 0.1 : 32.0;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: SizedBox(
        width: screenWidth,
        height: screenHeight,
        child: Stack(
        children: [
          // 1. BACKGROUND
          const TukareenBackground(),

          // 2. CONTENT
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 24),

                  // ── BACK BUTTON ──────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: const Icon(
                          Icons.arrow_back,
                          color: _textDark,
                          size: 28,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // ── PROFILE IMAGE SECTION ────────────────────────────
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: _buildProfileImageSection(),
                  ),

                  const SizedBox(height: 32),

                  // ── TEXT SECTION ──────────────────────────────────────
                  const Text(
                    'Oops! Kamu belum login',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: _textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: Text(
                      'Masuk atau buat akun untuk mengakses fitur\nTukareen lebih lanjut!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey.shade600,
                        height: 1.5,
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),

                  // ── BUTTONS ──────────────────────────────────────────
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: _buildButtons(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // PROFILE IMAGE SECTION
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildProfileImageSection() {
    return SizedBox(
      height: 300,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // ── Main profile image with rounded rectangle ──
          AnimatedContainer(
            duration: const Duration(seconds: 2),
            curve: Curves.easeInOutSine,
            transform: Matrix4.translationValues(dx3, dy3, 0),
            width: 240,
            height: 260,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: const Color(0xFFE0E0E0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.asset(
                'assets/images/unknown_profile.jpg',
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  color: const Color(0xFFE0E0E0),
                  child: const Icon(Icons.person,
                      color: Colors.grey, size: 80),
                ),
              ),
            ),
          ),

          // ── Lock badge (top-right) ──
          AnimatedPositioned(
            duration: const Duration(seconds: 2),
            curve: Curves.easeInOutSine,
            top: -10 + dy1,
            right: -10 + dx1,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: _orangeAccent,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: _orangeAccent.withValues(alpha: 0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.lock_person_outlined,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),

          // ── User group icon (bottom-left) ──
          AnimatedPositioned(
            duration: const Duration(seconds: 2),
            curve: Curves.easeInOutSine,
            bottom: -10 + dy2,
            left: -10 + dx2,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.people_alt_rounded,
                color: _purplePrimary,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // BUTTONS
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        // ── Login Button ──
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TukareenLoginScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _purplePrimary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text(
              'Login',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),

        // ── Registrasi Button ──
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TukareenRegisterScreen()),
              );
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: _purplePrimary,
              side: const BorderSide(color: _purplePrimary, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text(
              'Registrasi',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
