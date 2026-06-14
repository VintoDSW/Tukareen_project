import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../widgets/tukareen_background.dart';
import 'tukareen_detail_transaksi_kupon_screen.dart';

class TukareenPenggunaTerdaftarRiwayatScreen extends StatefulWidget {
  const TukareenPenggunaTerdaftarRiwayatScreen({super.key});

  @override
  State<TukareenPenggunaTerdaftarRiwayatScreen> createState() => _TukareenPenggunaTerdaftarRiwayatScreenState();
}

class _TukareenPenggunaTerdaftarRiwayatScreenState extends State<TukareenPenggunaTerdaftarRiwayatScreen> {
  int _selectedFilter = 0;

  final List<String> _filters = ['Semua', 'Point', 'Kupon', 'Ajak Teman'];

  // Data riwayat
  final List<Map<String, dynamic>> _allRiwayat = [
    {
      'type': 'kupon',
      'iconType': 'kupon',
      'category': null,
      'title': 'Kupon Diskon 55% E-Book\nTeknologi Multimedia Qoorva',
      'date': '08 April 2026, 08:00 WITA',
      'amountText': '- Rp. 27,000',
      'amountColor': const Color(0xFFEF4444),
      'showPointIcon': false,
    },
    {
      'type': 'ajak_teman',
      'iconType': 'ajak_teman',
      'category': 'Berhasil Ajak Teman',
      'title': 'Ajak Teman',
      'date': '25 Feb 2026, 23:00 WITA',
      'amountText': '+ 500 Point',
      'amountColor': const Color(0xFF10B981),
      'showPointIcon': true,
    },
  ];

  List<Map<String, dynamic>> get _filteredRiwayat {
    if (_selectedFilter == 0) return _allRiwayat;
    final filterType = _filters[_selectedFilter].toLowerCase().replaceAll(
      ' ',
      '_',
    );
    return _allRiwayat.where((item) => item['type'] == filterType).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // --- BACKGROUND GRADIENT ---
          const TukareenBackground(),

          // --- KONTEN ---
          SafeArea(
            child: _filteredRiwayat.isEmpty
                ? _buildEmptyState()
                : _buildRiwayatContent(),
          ),
        ],
      ),
    );
  }

  // --- EMPTY STATE ---
  Widget _buildEmptyState() {
    return SizedBox.expand(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 80),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Illustration
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Image.asset(
                  'assets/images/search_image.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.contain,
                  errorBuilder: (c, e, s) => const Icon(
                    Icons.inbox_outlined,
                    size: 120,
                    color: Color(0xFFD1C4E9),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // Title
              const Text(
                'Belum ada Aktivitas',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A2E),
                  letterSpacing: -0.3,
                ),
              ),

              const SizedBox(height: 10),

              // Subtitle
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 48),
                child: Text(
                  'Sepertinya kamu belum melakukan transaksi\natau aktivitas apapun. Ayo mulai Sekarang!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF6B7280),
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- RIWAYAT CONTENT (with search, filters, list) ---
  Widget _buildRiwayatContent() {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth > 600 ? screenWidth * 0.1 : 20.0,
            vertical: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSearchBar(),
              const SizedBox(height: 16),
              _buildFilterTabs(),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth > 600 ? screenWidth * 0.1 : 20.0,
            ).copyWith(bottom: 100),
            itemCount: _filteredRiwayat.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = _filteredRiwayat[index];
              return GestureDetector(
                onTap: () {
                  if (item['type'] == 'kupon') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TukareenDetailTransaksiKuponScreen(),
                      ),
                    );
                  }
                },
                child: _buildRiwayatItem(
                  category: item['category'],
                  title: item['title'],
                  date: item['date'],
                  amountText: item['amountText'],
                  amountColor: item['amountColor'],
                  showPointIcon: item['showPointIcon'],
                  iconType: item['iconType'],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // --- SEARCH BAR ---
  Widget _buildSearchBar() {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
      ),
      child: const Row(
        children: [
          SizedBox(width: 14),
          Icon(Icons.search, color: Color(0xFF9CA3AF), size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Cari Riwayat Aktivitas',
              style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  // --- FILTER TABS ---
  Widget _buildFilterTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(_filters.length, (index) {
          return Padding(
            padding: EdgeInsets.only(
              right: index < _filters.length - 1 ? 8 : 0,
            ),
            child: GestureDetector(
              onTap: () => setState(() => _selectedFilter = index),
              child: _buildFilterChip(
                _filters[index],
                isSelected: _selectedFilter == index,
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildFilterChip(String label, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF7743DB) : const Color(0xFFEBE6F8),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isSelected ? const Color(0xFF7743DB) : Colors.transparent,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          color: isSelected ? Colors.white : const Color(0xFF111827),
        ),
      ),
    );
  }

  // --- ICON BUILDER ---
  Widget _buildItemIcon(String iconType) {
    switch (iconType) {
      case 'point_buy':
        return Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            color: Color(0xFFEDE9FE),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: SvgPicture.asset(
              'assets/icons/logo_t.svg',
              width: 30,
              height: 30,
            ),
          ),
        );
      case 'scan_qr':
        return Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            color: Color(0xFFF0EBF8),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(
              Icons.qr_code_scanner_rounded,
              color: Color(0xFF7743DB),
              size: 24,
            ),
          ),
        );
      case 'ajak_teman':
        return Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            color: Color(0xFFEDE9FE),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(
              Icons.people_alt_rounded,
              color: Color(0xFF7743DB),
              size: 24,
            ),
          ),
        );
      case 'kupon':
        return Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            color: Color(0xFFEDE9FE),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: SvgPicture.asset(
              'assets/icons/kupon.svg',
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                Color(0xFF7743DB),
                BlendMode.srcIn,
              ),
            ),
          ),
        );
      default:
        return Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(
            color: Color(0xFFF3F4F6),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Icon(Icons.receipt_long, color: Colors.grey, size: 24),
          ),
        );
    }
  }

  // --- RIWAYAT ITEM ---
  Widget _buildRiwayatItem({
    String? category,
    required String title,
    required String date,
    required String amountText,
    required Color amountColor,
    required bool showPointIcon,
    required String iconType,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildItemIcon(iconType),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (category != null && category.isNotEmpty) ...[
                  Text(
                    category,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9CA3AF),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                ],
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                amountText,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: amountColor,
                ),
              ),
              if (showPointIcon) ...[
                const SizedBox(width: 4),
                Image.asset(
                  'assets/images/Tukareen_points.png',
                  width: 16,
                  height: 16,
                  errorBuilder: (c, e, s) => const SizedBox(width: 16, height: 16),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
