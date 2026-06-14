import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TukareenRegisterSuccessDialog extends StatefulWidget {
  const TukareenRegisterSuccessDialog({super.key});

  @override
  State<TukareenRegisterSuccessDialog> createState() => _TukareenRegisterSuccessDialogState();
}

class _TukareenRegisterSuccessDialogState extends State<TukareenRegisterSuccessDialog> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        child: Container(
          padding: const EdgeInsets.all(24),
          constraints: const BoxConstraints(maxWidth: 400),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon
                  Container(
                    width: 80,
                    height: 80,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF7A45E5), // Purple outer circle
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/icons/logo_t.svg',
                        width: 50,
                        height: 50,
                      ),
                    ),
                  ),
            const SizedBox(height: 24),
            
            // Title
            const Text(
              'Login Berhasil!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111827),
              ),
            ),
            const SizedBox(height: 12),
            
            // Subtitle
            RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  color: Color(0xFF111827),
                  height: 1.5,
                ),
                children: [
                  TextSpan(text: 'Selamat! Kamu berhasil membuat akun, dan mendapatkan bonus '),
                  TextSpan(
                    text: '100 Poin gratis',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7A45E5),
                    ),
                  ),
                  TextSpan(text: '! Yuk kumpulkan point & kupon sekarang!'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7A45E5),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Tutup',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showTukareenRegisterSuccessDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.3),
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
        child: const TukareenRegisterSuccessDialog(),
      );
    },
  );
}
