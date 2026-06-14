import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Widget Bottom Navigation Bar Tukareen
/// Penggunaan:
///   TukareenBottomNav(
///     currentIndex: _currentIndex,
///     onTap: (index) => setState(() => _currentIndex = index),
///   )
class TukareenBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const TukareenBottomNav({super.key, this.currentIndex = 0, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          top: BorderSide(color: Color(0xFF7743DB), width: 2.0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildNavItem(
            index: 0,
            svgAsset: 'assets/icons/icon_beranda.svg',
            label: 'Beranda',
          ),
          _buildNavItem(
            index: 1,
            icon: Icons.storefront_outlined,
            label: 'Merchant',
          ),
          // Spacer untuk area tengah (kupon circle diposisikan via Stack di MainScreen)
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () => onTap?.call(2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    'Kupon Saya',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: currentIndex == 2
                          ? const Color(0xFF5B21CB)
                          : const Color(0xFFA0A4B0),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
          _buildNavItem(
            index: 3,
            icon: Icons.history_rounded,
            label: 'Riwayat',
          ),
          _buildNavItem(
            index: 4,
            icon: Icons.person_outline_rounded,
            label: 'Akun',
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    IconData? icon,
    String? svgAsset,
    required String label,
  }) {
    final bool isSelected = currentIndex == index;
    final Color activeColor = const Color(0xFF5B21CB);
    final Color inactiveColor = Colors.grey.shade400;
    final Color itemColor = isSelected ? activeColor : inactiveColor;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap?.call(index),
        child: Container(
          color: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (svgAsset != null)
                SvgPicture.asset(
                  svgAsset,
                  width: 26,
                  height: 26,
                  colorFilter: ColorFilter.mode(itemColor, BlendMode.srcIn),
                )
              else if (icon != null)
                Icon(icon, color: itemColor, size: 26),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  color: itemColor,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Floating Kupon Circle Button — dipakai di MainScreen sebagai overlay
/// agar lingkaran bisa muncul di atas nav bar dan tetap bisa di-tap.
class TukareenKuponFloatingButton extends StatelessWidget {
  final bool isSelected;
  final VoidCallback? onTap;

  const TukareenKuponFloatingButton({
    super.key,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        // Lingkaran paling luar: 68x68
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          // Saat dipilih: fill #5B21CB, saat tidak: fill #F9FAFB
          color: isSelected ? const Color(0xFF5B21CB) : const Color(0xFFF9FAFB),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6D28D9).withValues(alpha: 0.30),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Container(
            // Lingkaran dalam: 58x58, fill #7743DB
            width: 58,
            height: 58,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF7743DB),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Image.asset(
                  'assets/images/kupon.png',
                  errorBuilder: (c, e, s) => const Icon(
                    Icons.confirmation_num_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
