import 'package:flutter/material.dart';

void showTukareenBigPromoDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.6),
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: _TukareenBigPromoContent(),
      );
    },
  );
}

class _TukareenBigPromoContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 800),
        tween: Tween<double>(begin: 0.0, end: 1.0),
        curve: Curves.elasticOut, // Provides the bouncing effect
        builder: (context, scaleValue, child) {
          return Transform.scale(
            scale: scaleValue,
            child: child,
          );
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
          // Main promo image
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              'assets/images/big_popup_promo.png',
              width: MediaQuery.of(context).size.width * 0.75, // Slightly smaller width
              fit: BoxFit.contain,
            ),
          ),
          
          // Close button positioned at the top right, overlapping the image
          Positioned(
            top: -16,
            right: -16,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF7743DB), // Purple color similar to other elements
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 20,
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
