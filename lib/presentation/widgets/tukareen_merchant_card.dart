import 'package:flutter/material.dart';

/// Reusable Merchant Card widget for the Merchant grid.
///
/// Usage:
/// ```dart
/// TukareenMerchantCard(
///   logoPath: 'assets/images/logo_stikom.png',
///   name: 'ITB STIKOM Bali',
///   category: 'Education',
///   onTap: () {},
/// )
/// ```
class TukareenMerchantCard extends StatelessWidget {
  final String logoPath;
  final String name;
  final String category;
  final VoidCallback? onTap;

  const TukareenMerchantCard({
    super.key,
    required this.logoPath,
    required this.name,
    required this.category,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo merchant
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                logoPath,
                width: 56,
                height: 56,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) => Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE4D9F8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.store_rounded,
                    color: Color(0xFF7743DB),
                    size: 28,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Nama merchant
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                name,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF020000),
                  height: 1.45,
                  letterSpacing: -0.24,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 2),
            // Kategori merchant
            Text(
              category,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 10,
                fontWeight: FontWeight.w400,
                color: Color(0xFF8B2CF5),
                height: 1.45,
                letterSpacing: -0.24,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
