import 'package:flutter/material.dart';

/// ============================================================
/// Promo Pop-Up Badge Widget
/// ============================================================
/// Widget floating "Promo!" badge yang tampil di antara Riwayat & Akun
/// pada bottom navigation bar. Menggunakan gambar promo_badge.png.
/// Memiliki 2 ukuran: besar & kecil.

// ── Badge ukuran ──
enum PromoBadgeSize { small, large }

/// Floating Promo Badge — ditampilkan di MainScreen sebagai overlay
/// di antara tab Riwayat dan Akun.
class TukareenPromoBadge extends StatefulWidget {
  final PromoBadgeSize badgeSize;
  final VoidCallback? onTap;

  const TukareenPromoBadge({
    super.key,
    this.badgeSize = PromoBadgeSize.large,
    this.onTap,
  });

  @override
  State<TukareenPromoBadge> createState() => _TukareenPromoBadgeState();
}

class _TukareenPromoBadgeState extends State<TukareenPromoBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.12).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  // Ukuran badge: besar = 100, kecil = 70
  double get _badgeSize =>
      widget.badgeSize == PromoBadgeSize.large ? 100 : 70;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _pulseAnimation.value,
          child: child,
        );
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: SizedBox(
          width: _badgeSize,
          height: _badgeSize,
          child: Image.asset(
            'assets/images/promo_badge.png',
            fit: BoxFit.contain,
            errorBuilder: (c, e, s) => const Icon(
              Icons.local_offer_rounded,
              color: Color(0xFF7743DB),
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}
