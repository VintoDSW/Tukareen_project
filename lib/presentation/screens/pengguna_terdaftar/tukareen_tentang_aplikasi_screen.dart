import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../widgets/tukareen_background.dart';

class TukareenTentangAplikasiScreen extends StatelessWidget {
  const TukareenTentangAplikasiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Tentang Aplikasi Tukareen',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111827),
          ),
        ),
      ),
      body: SizedBox.expand(
        child: Stack(
          children: [
            const TukareenBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFF7743DB)),
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/logo_tukareen.png',
                        height: 120,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Description
                  const Text(
                    'Tukareen adalah platform penukaran kupon cerdas yang mengintegrasikan poin dan reward untuk pengalaman belanja yang lebih hemat. dan tersedia berbagai merchant untuk memenuhi kebutuhan dari pengguna',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF4B5563),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Visi Kami
                  const Text(
                    'Visi Kami',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7743DB),
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // Visi Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Memberikan akses penghematan yang nyata bagi setiap orang melalui ekosistem pertukaran nilai yang transparan, mudah digunakan, dan saling menguntungkan.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF4B5563),
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Integrasi Poin Card
                  _buildFeatureCard(
                    iconWidget: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF7743DB),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/logo_t.svg',
                          width: 24,
                          height: 24,
                        ),
                      ),
                    ),
                    title: 'Integrasi Poin Tukareen',
                    description: 'Tukar poin dari berbagai merchant dengan mudah.',
                  ),
                  const SizedBox(height: 16),

                  // Merchant Card
                  _buildFeatureCard(
                    iconWidget: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF7743DB),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/icons/bag.svg',
                          width: 20,
                          height: 20,
                          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                        ),
                      ),
                    ),
                    title: 'Merchant yang menarik',
                    description: 'Terdapat beragam merchant yang siap melayani pesanan kamu!',
                  ),
                  const SizedBox(height: 16),

                  // Promo Eksklusif Card
                  _buildFeatureCard(
                    iconWidget: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF7743DB),
                      ),
                      child: const Icon(Icons.confirmation_num_rounded, color: Colors.white, size: 20),
                    ),
                    title: 'Promo Eksklusif',
                    description: 'Akses ke penawaran promo menarik yang belum tentu ada di tempat lain.',
                  ),
                  const SizedBox(height: 40),

                  // Footer
                  const Center(
                    child: Column(
                      children: [
                        Text(
                          'Versi 1.0',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4B5563),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '© 2026 Tukareen Team\n(Vinto, Krisna Putra, Krisna Yasa, Gus Dika)',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4B5563),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required Widget iconWidget,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          iconWidget,
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF4B5563),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
