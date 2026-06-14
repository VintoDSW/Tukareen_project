import 'package:flutter/material.dart';
import '../../widgets/tukareen_background.dart';
import '../../widgets/tukareen_kupon_card.dart';
import 'tukareen_kupon_detail_screen.dart';

class TukareenQoorvaDetailScreen extends StatefulWidget {
  const TukareenQoorvaDetailScreen({super.key});

  @override
  State<TukareenQoorvaDetailScreen> createState() =>
      _TukareenQoorvaDetailScreenState();
}

class _TukareenQoorvaDetailScreenState
    extends State<TukareenQoorvaDetailScreen> {
  int _selectedTab = 0;
  final List<String> _tabs = ['Kupon', 'Informasi'];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Stack(
          children: [
            // --- 1. BACKGROUND GRADIENT ---
            const TukareenBackground(),

            // --- 2. KONTEN UTAMA ---
            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.only(
                  left: screenWidth > 600 ? screenWidth * 0.1 : 20.0,
                  right: screenWidth > 600 ? screenWidth * 0.1 : 20.0,
                  top: 40.0, // Increased top padding to lower the header
                  bottom: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- HEADER: Back + Title ---
                    _buildHeader(),
                    const SizedBox(height: 20),

                    // --- BANNER CARD ---
                    _buildBannerCard(),
                    const SizedBox(height: 24),

                    // --- TABS ---
                    _buildTabs(),
                    const SizedBox(height: 20),

                    // --- TAB CONTENT ---
                    _buildTabContent(),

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

  // ============================================================
  // --- HEADER: Back Arrow + QOORVA Title ---
  // ============================================================
  Widget _buildHeader() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back,
              color: Color(0xFF1A1A2E),
              size: 28,
            ),
          ),
        ),
        const Text(
          'QOORVA',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1A1A2E),
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // --- BANNER CARD ---
  // ============================================================
  Widget _buildBannerCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Full background image from assets
            Image.asset(
              'assets/images/qoorva_merchant_bg.png',
              width: double.infinity,
              fit: BoxFit.fitWidth,
              errorBuilder: (c, e, s) => const SizedBox(height: 200),
            ),
            // Custom QOORVA Badge Overlay
            Positioned(
              left: 18,
              top: 16,
              child: SizedBox(
                height: 40, // Scaled down from 52
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    // The pill shape part
                    Container(
                      margin: const EdgeInsets.only(left: 20), // Scaled down from 26
                      padding: const EdgeInsets.only(
                        left: 28, // Scaled down from 36
                        right: 18, // Scaled down from 24
                        top: 6,
                        bottom: 6,
                      ),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(20), // Scaled down from 24
                          bottomRight: Radius.circular(20), // Scaled down from 24
                        ),
                        border: Border(
                          top: BorderSide(color: Color(0xFF9575CD), width: 0.8),
                          bottom: BorderSide(color: Color(0xFF9575CD), width: 0.8),
                          right: BorderSide(color: Color(0xFF9575CD), width: 0.8),
                        ),
                      ),
                      child: const Text(
                        'QOORVA',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13, // Scaled down from 16
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1A2E),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    // The circle logo part
                    Container(
                      width: 40, // Scaled down from 52
                      height: 40, // Scaled down from 52
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF9575CD), width: 0.8),
                      ),
                      child: Center(
                        child: Image.asset(
                          'assets/images/logo_qoorva.png',
                          width: 28, // Scaled down from 36
                          height: 28, // Scaled down from 36
                          fit: BoxFit.contain,
                          errorBuilder: (c, e, s) => Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              color: Color(0xFFEDE7F6),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.store, color: Color(0xFF7743DB), size: 16),
                          ),
                        ),
                      ),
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

  // ============================================================
  // --- TABS: Kupon | Informasi | Lokasi ---
  // ============================================================
  Widget _buildTabs() {
    // Map index to Alignment x value: 0 -> -1.0 (left), 1 -> 1.0 (right)
    final alignmentX = _selectedTab == 0 ? -1.0 : 1.0;

    return Container(
      height: 56,
      padding: const EdgeInsets.all(6), // Margin for the sliding pill
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // 1. The sliding purple pill
          AnimatedAlign(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            alignment: Alignment(alignmentX, 0.0),
            child: FractionallySizedBox(
              widthFactor: 1 / _tabs.length,
              heightFactor: 1.0,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF7743DB),
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ),
          // 2. The tab texts
          Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: List.generate(_tabs.length, (index) {
              final bool isActive = _selectedTab == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedTab = index),
                  behavior: HitTestBehavior.opaque, // Ensures the entire area is clickable
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15,
                        fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                        color: isActive ? Colors.white : const Color(0xFF1A1A2E),
                      ),
                      child: Text(_tabs[index]),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // --- TAB CONTENT ---
  // ============================================================
  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 0:
        return _buildKuponTab();
      case 1:
        return _buildInformasiTab();
      default:
        return _buildKuponTab();
    }
  }

  // --- KUPON TAB ---
  Widget _buildKuponTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TukareenKuponCard(
          tags: const ['Qoorva', 'Pendidikan'],
          title: 'Kupon Diskon 55% E-Book Teknologi Multimedia Qoorva',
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
      ],
    );
  }

  // --- INFORMASI TAB ---
  Widget _buildInformasiTab() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tentang Qoorva',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A2E),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Qoorva merupakan portal pendidikan inovatif yang didedikasikan untuk membantu individu menemukan dan mengoptimalkan potensi diri di era transformasi digital. Platform ini menawarkan ekosistem pembelajaran yang fleksibel dan komprehensif melalui berbagai format, mulai dari kelas mandiri berbasis video, kelas interaktif bersama praktisi, hingga koleksi e-book praktis yang dapat diakses kapan saja. Dengan fokus pada kemudahan akses, Qoorva hadir sebagai solusi bagi pelajar, mahasiswa, maupun profesional yang ingin memperdalam keahlian tanpa terbatas oleh jarak dan waktu.',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Colors.grey.shade600,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 20),
          _buildInfoRow(Icons.category_rounded, 'Kategori', 'Pendidikan'),
          const SizedBox(height: 12),
          _buildInfoRow(Icons.language_rounded, 'Website', 'qoorva.com'),
          const SizedBox(height: 12),
          _buildInfoRow(Icons.email_rounded, 'Email', 'info@qoorva.com'),
          const SizedBox(height: 12),
          _buildInfoRow(Icons.phone_rounded, 'Telepon', '+62 812-3456-7890'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFF3EEFA),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF7743DB), size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }


}
