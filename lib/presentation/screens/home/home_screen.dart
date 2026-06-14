import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../presentation/widgets/tukareen_kupon_card.dart'; // ← import kupon card widget
import '../../../presentation/widgets/tukareen_info_terkini.dart'; // ← import info terkini widget
import '../../../presentation/widgets/tukareen_background.dart';
import 'tukareen_kupon_detail_screen.dart'; // ← import halaman detail kupon
import 'tukareen_login_request_screen.dart'; // ← import halaman login request
import 'tukareen_notification_screen.dart'; // ← import halaman notifikasi
import 'tukareen_cart_screen.dart'; // ← import halaman keranjang
import 'tukareen_eksplore_kupon_screen.dart'; // ← import halaman eksplore kupon

class TukareenHomeScreen extends StatefulWidget {
  const TukareenHomeScreen({super.key});

  @override
  State<TukareenHomeScreen> createState() => _TukareenHomeScreenState();
}

class _TukareenHomeScreenState extends State<TukareenHomeScreen> {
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
                  _buildHeader(),
                  const SizedBox(height: 20),
                  _buildPointsCard(screenWidth),
                  const SizedBox(height: 28),
                  _buildActionGrid(context),
                  const SizedBox(height: 32),

                  // --- INFO TERKINI (SLIDER) ---
                  const Text(
                    'Info Terkini!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TukareenInfoTerkini(
                    slides: allInfoSlides,
                    onSlideTap: (slide) {
                      if (slide.badge == 'Qoorva') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TukareenKuponDetailScreen(),
                          ),
                        );
                      } else if (slide.badge == 'Tukareen') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TukareenLoginRequestScreen(),
                          ),
                        );
                      }
                    },
                  ),

                  const SizedBox(height: 32),
                  _buildSectionTitle(
                    'Kupon Terkini',
                    onSeeAll: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TukareenEksploreKuponScreen(),
                      ),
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
    );
  }

  // ============================================================
  // --- HEADER ---
  // ============================================================
  Widget _buildHeader() {
    return Row(
      children: [
        // Avatar
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TukareenLoginRequestScreen()),
          ),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[200],
              border: Border.all(color: const Color(0xFF6A35FF), width: 0.5),
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/unknown_profile.jpg',
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  color: Colors.grey[200],
                  child: const Icon(Icons.person, color: Colors.grey),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Teks
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo,',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
              Text(
                'Silahkan login',
                style: TextStyle(
                  color: Color(0xFF141217),
                  fontFamily: 'Inter',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        // Ikon Shopping Bag
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TukareenCartScreen()),
            );
          },
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.black.withValues(alpha: 0.08),
                width: 1,
              ),
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/bag.svg',
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF374151),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        // Ikon Bell dengan notif dot
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TukareenNotificationScreen()),
            );
          },
          child: SizedBox(
            width: 40,
            height: 40,
            child: Stack(
              children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.08),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/icons/bell.svg',
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(
                      Color(0xFF374151),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        ), // <-- Missing closing for GestureDetector
      ],
    );
  }

  // ============================================================
  // --- POINTS CARD ---
  // ============================================================
  Widget _buildPointsCard(double screenWidth) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 16, 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFFFCB351), Color(0xFFF99B1C)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFCB351).withValues(alpha: 0.45),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Kiri: label + poin
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tukareen Point Kamu :',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo T (SVG sudah punya circle emas sendiri)
                    SvgPicture.asset(
                      'assets/icons/logo_t.svg',
                      width: 50,
                      height: 50,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '0',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: screenWidth > 400 ? 42 : 32,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Kanan: Beri Point button
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TukareenLoginRequestScreen()),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.28),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/gift.svg',
                      width: 30,
                      height: 30,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Beri Point',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // --- ACTION GRID ---
  // ============================================================
  Widget _buildActionGrid(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionItem(
          context,
          iconWidget: const Icon(
            Icons.confirmation_num_rounded,
            color: Color(0xFF7743DB),
            size: 26,
          ),
          label: 'Beli Kupon',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TukareenEksploreKuponScreen()),
          ),
        ),
        _buildActionItem(
          context,
          iconWidget: const Icon(
            Icons.people_alt_rounded,
            color: Color(0xFF7743DB),
            size: 26,
          ),
          label: 'Ajak Teman',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TukareenLoginRequestScreen()),
          ),
        ),
        _buildActionItem(
          context,
          iconWidget: const Icon(
            Icons.qr_code_scanner_rounded,
            color: Color(0xFF7743DB),
            size: 26,
          ),
          label: 'Scan QR',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TukareenLoginRequestScreen()),
          ),
        ),
        _buildActionItem(
          context,
          iconWidget: const Icon(
            Icons.emoji_events_rounded,
            color: Color(0xFF7743DB),
            size: 26,
          ),
          label: 'Bonus Harian',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TukareenLoginRequestScreen()),
          ),
        ),
      ],
    );
  }

  Widget _buildActionItem(
    BuildContext context, {
    required Widget iconWidget,
    required String label,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 64,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFEDE7F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(child: iconWidget),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF374151),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, {VoidCallback? onSeeAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111827),
          ),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: const Text(
            'Lihat Semua',
            style: TextStyle(
              color: Color(0xFF5B21CB),
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
