import 'package:flutter/material.dart';
import '../../../presentation/widgets/tukareen_kupon_card.dart';
import '../../../presentation/widgets/tukareen_background.dart';
import '../home/tukareen_kupon_detail_screen.dart';
import '../home/tukareen_eksplore_kupon_screen.dart';
import 'tukareen_daftar_kupon_saya_screen.dart';

class TukareenPenggunaTerdaftarKuponScreen extends StatelessWidget {
  const TukareenPenggunaTerdaftarKuponScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: SizedBox(
        width: screenWidth,
        height: screenHeight,
        child: Stack(
          children: [
            // --- 1. BACKGROUND GRADIENT (full coverage) ---
            const TukareenBackground(),

            // --- 2. KONTEN UTAMA ---
            SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 600 ? screenWidth * 0.1 : 20.0,
                  vertical: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

                    // --- TOTAL KUPON CARD ---
                    _buildTotalKuponCard(context),
                    const SizedBox(height: 30),

                    // --- KUPON TERSEDIA SECTION ---
                    const Text(
                      'Kupon Tersedia',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TukareenKuponCard(
                      tags: const ['Qoorva', 'Pendidikan'],
                      title:
                          'Kupon Diskon 55% E-Book Teknologi Multimedia Qoorva',
                      price: 'Rp. 27,000',
                      validUntil: '08 Agustus 2026',
                      stock: '100/100',
                      imagePath: 'assets/images/qoorva_TM_Ebook.jpg',
                      onBeli: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TukareenKuponDetailScreen(),
                        ),
                      ),
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalKuponCard(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias, // Ensures circles don't overflow the rounded corners
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF9B6FE0), Color(0xFF5B21CB)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7743DB).withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background gradient circle 1 (top-right)
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.15),
                    Colors.white.withValues(alpha: 0.0),
                  ],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
              ),
            ),
          ),
          // Background gradient circle 2 (bottom-left)
          Positioned(
            left: -40,
            bottom: -40,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.15),
                    Colors.white.withValues(alpha: 0.0),
                  ],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
              ),
            ),
          ),
          // Main Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // "Total Kupon Tukareen kamu"
                const Text(
                  'Total Kupon Tukareen kamu',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 10),
                // Kupon icon + "0 Kupon"
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/kupon.png',
                      width: 40,
                      height: 40,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const SizedBox(width: 40, height: 40),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      '0 Kupon',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                // Two pill buttons row (matching the image)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildPillButton(
                      Icons.add, 
                      'Beli Kupon',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const TukareenEksploreKuponScreen()),
                      ),
                    ),
                    const SizedBox(width: 10),
                    _buildPillButton(
                      Icons.swap_horiz_rounded, 
                      'Tukar Kupon',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TukareenDaftarKuponSayaScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPillButton(IconData icon, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.25),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 16),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Inter',
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
