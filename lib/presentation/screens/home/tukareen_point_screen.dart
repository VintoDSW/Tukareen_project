import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../widgets/tukareen_background.dart';

class TukareenPointScreen extends StatelessWidget {
  const TukareenPointScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // --- 1. BACKGROUND GRADIENT ---
          const TukareenBackground(),

          // --- 2. KONTEN UTAMA ---
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 600 ? screenWidth * 0.1 : 20.0,
                vertical: 20.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTotalPointCard(),
                  const SizedBox(height: 16),

                  _buildInfoRow(
                    icon: Icons.monetization_on_outlined,
                    iconColor: const Color(0xFFFCB351),
                    text: '1 Point Tukareen = Rp. 500',
                    leadingWidget: SvgPicture.asset(
                      'assets/icons/logo_t.svg',
                      width: 24,
                      height: 24,
                    ),
                  ),
                  const SizedBox(height: 10),

                  _buildInfoRow(
                    icon: Icons.info_outline,
                    iconColor: const Color(0xFF9CA3AF),
                    text: 'Informasi Tentang Point Tukareen',
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF9CA3AF),
                    ),
                  ),
                  const SizedBox(height: 30),

                  _buildSectionTitle('Riwayat Penukaran Point'),
                  const SizedBox(height: 16),
                  _buildRiwayatList(),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalPointCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFDD07A), Color(0xFFFCB351)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFE5C1).withValues(alpha: 1.0),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Total Point Tukareen kamu',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/icons/logo_t.svg',
                width: 52,
                height: 52,
              ),
              const SizedBox(width: 12),
              const Text(
                '2.500',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.add, color: Colors.white, size: 18),
                SizedBox(width: 6),
                Text(
                  'Beli Point',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required Color iconColor,
    required String text,
    Widget? trailing,
    Widget? leadingWidget,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          leadingWidget ?? Icon(icon, color: iconColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF374151),
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Text(
          'Lihat Semua',
          style: TextStyle(
            color: Color(0xFF5B21CB),
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildRiwayatList() {
    final List<Map<String, dynamic>> riwayat = [
      {
        'brand': 'Qoorva',
        'title': 'Kelas Blender 3D Diskon 5%',
        'date': '28 Feb 2026, 22:00 WITA',
        'points': -500,
      },
      {
        'brand': '',
        'title': 'Beli Point',
        'date': '28 Feb 2026, 21:00 WITA',
        'points': 500,
      },
      {
        'brand': 'Qoorva',
        'title': 'Kelas Graphic Design Diskon 5%',
        'date': '27 Feb 2026, 22:01 WITA',
        'points': -500,
      },
      {
        'brand': '',
        'title': 'Beli Point',
        'date': '26 Feb 2026, 20:00 WITA',
        'points': 500,
      },
    ];

    return Column(
      children: riwayat.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _buildRiwayatItem(item),
        );
      }).toList(),
    );
  }

  Widget _buildRiwayatItem(Map<String, dynamic> item) {
    final bool isIncome = (item['points'] as int) > 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isIncome
                  ? const Color(0xFFD1FAE5)
                  : const Color(0xFFFFE4E4),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                isIncome ? Icons.trending_up : Icons.trending_down,
                color: isIncome
                    ? const Color(0xFF10B981)
                    : const Color(0xFFEF4444),
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if ((item['brand'] as String).isNotEmpty)
                  Text(
                    item['brand'] as String,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9CA3AF),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                Text(
                  item['title'] as String,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item['date'] as String,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),

          Row(
            children: [
              Text(
                '${isIncome ? '+' : '-'} ${(item['points'] as int).abs()} Point',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isIncome
                      ? const Color(0xFF10B981)
                      : const Color(0xFFEF4444),
                ),
              ),
              const SizedBox(width: 6),
              Image.asset(
                'assets/images/Tukareen_points.png',
                width: 28,
                height: 28,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
