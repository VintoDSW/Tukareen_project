import 'package:flutter/material.dart';
import '../../widgets/tukareen_background.dart';

class TukareenKebijakanPrivasiScreen extends StatelessWidget {
  const TukareenKebijakanPrivasiScreen({super.key});

  String _getCurrentDateFormatted() {
    final now = DateTime.now();
    final List<String> months = [
      '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${now.day} ${months[now.month]} ${now.year}';
  }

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
          'Kebijakan Privasi',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111827),
          ),
        ),
      ),
      body: Stack(
        children: [
          const TukareenBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              physics: const BouncingScrollPhysics(),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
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
                    Text(
                      'Terakhir diperbarui: ${_getCurrentDateFormatted()}.',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Kami di Tukareen menghargai privasi Anda. Kebijakan Privasi ini menjelaskan bagaimana kami mengumpulkan, menggunakan, mengungkapkan, dan melindungi informasi Anda saat Anda menggunakan aplikasi seluler Tukareen dan layanan platform pertukaran kupon kami.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF4B5563),
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    _buildListSection(
                      title: '1. Informasi yang Kami Kumpulkan',
                      items: [
                        'Data Profil: Nama, alamat email, nomor telepon, dan foto profil.',
                        'Data Transaksi: Riwayat pembelian, kupon yang diklaim, dan poin reward.',
                        'Data Perangkat: Model perangkat, sistem operasi, alamat IP.',
                      ],
                    ),
                    const SizedBox(height: 24),

                    _buildListSection(
                      title: '2. Penggunaan Informasi',
                      subtitle: 'Kami menggunakan informasi yang dikumpulkan untuk:',
                      items: [
                        'Menyediakan dan meningkatkan layanan aplikasi Tukareen.',
                        'Personalisasi penawaran dan rekomendasi merchant berdasarkan preferensi.',
                        'Keamanan akun dan pencegahan penipuan.',
                      ],
                    ),
                    const SizedBox(height: 24),

                    _buildSimpleSection(
                      '3. Berbagi dengan Pihak Ketiga',
                      'Kami tidak menjual data pribadi Anda. Kami mungkin membagikan data anonim atau agregat dengan mitra merchant kami untuk program loyalitas (Kemitraan Merchant).',
                    ),
                    const SizedBox(height: 24),

                    _buildSimpleSection(
                      '4. Keamanan Data',
                      'Kami menerapkan langkah-langkah keamanan teknis dan organisasi yang dirancang untuk melindungi informasi Anda dari akses, pengungkapan, atau penghancuran yang tidak sah. Namun, tidak ada sistem transmisi internet yang 100% aman.',
                    ),
                    const SizedBox(height: 24),

                    _buildSimpleSection(
                      '5. Hak Pengguna',
                      'Anda memiliki hak untuk mengakses, mengoreksi, atau menghapus data pribadi Anda. Anda dapat mengatur preferensi ini melalui menu Pengaturan Akun di aplikasi.',
                    ),
                    const SizedBox(height: 24),

                    _buildSimpleSection(
                      '6. Perubahan Kebijakan',
                      'Kami dapat memperbarui Kebijakan Privasi ini dari waktu ke waktu. Kami akan memberi tahu Anda tentang perubahan materiil melalui aplikasi atau email.',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListSection({
    required String title,
    String? subtitle,
    required List<String> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111827),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF4B5563),
              height: 1.6,
            ),
          ),
        ],
        const SizedBox(height: 8),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.only(left: 12, bottom: 8),
              child: Text(
                item,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF4B5563),
                  height: 1.6,
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildSimpleSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF4B5563),
            height: 1.6,
          ),
        ),
      ],
    );
  }
}
