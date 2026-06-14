import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_background.dart';

class TukareenCartScreen extends StatelessWidget {
  const TukareenCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 1. Background Gradient
          const TukareenBackground(),

          // 2. Content
          SafeArea(
            child: Column(
              children: [
                // --- Header ---
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 40, bottom: 16),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF111827),
                            size: 28,
                          ),
                        ),
                      ),
                      const Text(
                        'Keranjang Saya',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 2),

                // --- Central Graphic ---
                SizedBox(
                  width: 240,
                  height: 240,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      // White Base Circle
                      Container(
                        width: 180,
                        height: 180,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                      // Purple Bag Icon
                      const Icon(
                        Icons.shopping_bag_outlined,
                        color: Color(0xFF7743DB),
                        size: 90,
                      ),
                      // Floating Yellow Circle (Left)
                      const _FloatingCircle(
                        left: 10,
                        top: 80,
                        size: 45,
                        color: Color(0xFFFFCA43),
                      ),
                      // Floating Light Purple Circle (Top Right)
                      const _FloatingCircle(
                        right: 25,
                        top: 20,
                        size: 55,
                        color: Color(0xFFE2D4F0),
                      ),
                      // Floating Orange Circle (Bottom Right)
                      const _FloatingCircle(
                        right: 40,
                        bottom: 25,
                        size: 35,
                        color: Color(0xFFFF9800),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // --- Texts ---
                const Text(
                  'Keranjang Kosong',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Kamu belum menambahkan kupon\natau item apapun ke dalam keranjang.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                    color: Colors.grey.shade600,
                  ),
                ),

                const Spacer(flex: 3),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingCircle extends StatefulWidget {
  final double? left;
  final double? right;
  final double? top;
  final double? bottom;
  final double size;
  final Color color;

  const _FloatingCircle({
    this.left,
    this.right,
    this.top,
    this.bottom,
    required this.size,
    required this.color,
  });

  @override
  State<_FloatingCircle> createState() => _FloatingCircleState();
}

class _FloatingCircleState extends State<_FloatingCircle> {
  late double _offsetX;
  late double _offsetY;
  late Timer _timer;
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    _offsetX = _random.nextDouble() * 20 - 10;
    _offsetY = _random.nextDouble() * 20 - 10;
    
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (mounted) {
        setState(() {
          _offsetX = _random.nextDouble() * 20 - 10;
          _offsetY = _random.nextDouble() * 20 - 10;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(seconds: 3),
      curve: Curves.easeInOutSine,
      left: widget.left != null ? widget.left! + _offsetX : null,
      right: widget.right != null ? widget.right! + _offsetX : null,
      top: widget.top != null ? widget.top! + _offsetY : null,
      bottom: widget.bottom != null ? widget.bottom! + _offsetY : null,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: widget.color,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
