import 'package:flutter/material.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_background.dart';

class TukareenKuponDetailInfoScreen extends StatelessWidget {
  const TukareenKuponDetailInfoScreen({super.key});

  static const Color _purplePrimary = Color(0xFF7A45E5);
  static const Color _textDark = Color(0xFF1A1A2E);

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double horizontalPadding = screenWidth > 600 ? screenWidth * 0.1 : 24.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background
          const TukareenBackground(),

          // Main Content
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                // App Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: _textDark),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      const Expanded(
                        child: Text(
                          'Detail Kupon',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: _textDark,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48), // To balance the back button
                    ],
                  ),
                ),

                // Scrollable Content
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Card 1: Main Info
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Promo E-Book Teknologi\nMultimedia DISKON 55%',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: _textDark,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Icon(Icons.calendar_today_outlined, size: 16, color: Colors.grey.shade500),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Valid hingga 08 Agustus 2026',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(Icons.store_outlined, size: 16, color: Colors.grey.shade500),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Merchant: Qoorva',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 20),
                                child: Divider(color: Colors.grey.shade300, height: 1),
                              ),
                              const Text(
                                'Rp. 27.000',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: _purplePrimary,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Card 2: Details
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Deskripsi Kupon
                              _buildSectionTitle(Icons.info_outline, 'Deskripsi Kupon'),
                              const SizedBox(height: 12),
                              Text(
                                'Kupon ini memberikan potongan harga sebesar 55% untuk pembelian E-Book Teknologi Multimedia. Kupon hanya dapat digunakan satu kali per transaksi dan tidak dapat digabungkan dengan promo lainnya.',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                  height: 1.6,
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 20),
                                child: Divider(color: _textDark, thickness: 1, height: 1),
                              ),

                              // Syarat & Ketentuan
                              _buildSectionTitle(Icons.description_outlined, 'Syarat & Ketentuan'),
                              const SizedBox(height: 12),
                              _buildBulletPoint('Berlaku untuk semua pengguna platform Qoorva.'),
                              _buildBulletPoint('Tidak ada minimum batas transaksi pembelian.'),
                              _buildBulletPoint('Kupon tidak dapat diuangkan dalam bentuk apapun.'),
                              _buildBulletPoint('Qoorva berhak membatalkan transaksi jika ditemukan adanya indikasi kecurangan atau pelanggaran.'),

                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 20),
                                child: Divider(color: _textDark, thickness: 1, height: 1),
                              ),

                              // Cara Penggunaan
                              _buildSectionTitle(Icons.help_outline, 'Cara Penggunaan'),
                              const SizedBox(height: 12),
                              _buildBulletPoint('Pilih E-Book Teknologi Multimedia lalu tambahkan ke keranjang belanja Anda.'),
                              _buildBulletPoint('Masuk ke halaman keranjang belanja dan lanjutkan ke proses checkout.'),
                              _buildBulletPoint('Pada halaman checkout, pilih menu "Gunakan Promo/Kupon".'),
                              _buildBulletPoint('Pilih kupon ini dari daftar kupon yang tersedia dan klik "Gunakan".'),
                              _buildBulletPoint('Total harga akan otomatis terpotong sesuai nominal diskon yang tertera.'),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: _purplePrimary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: _purplePrimary, size: 18),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: _textDark,
          ),
        ),
      ],
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6, right: 12, left: 4),
            child: Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade500,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                color: Colors.grey.shade600,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
