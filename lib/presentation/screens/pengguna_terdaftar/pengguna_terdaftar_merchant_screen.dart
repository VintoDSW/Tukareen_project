import 'package:flutter/material.dart';
import '../../widgets/tukareen_merchant_card.dart';
import '../../widgets/tukareen_background.dart';
import '../home/tukareen_qoorva_detail_screen.dart';

class TukareenPenggunaTerdaftarMerchantScreen extends StatefulWidget {
  const TukareenPenggunaTerdaftarMerchantScreen({super.key});

  @override
  State<TukareenPenggunaTerdaftarMerchantScreen> createState() => _TukareenPenggunaTerdaftarMerchantScreenState();
}

class _TukareenPenggunaTerdaftarMerchantScreenState extends State<TukareenPenggunaTerdaftarMerchantScreen> {
  int _selectedFilter = 0;

  // Daftar filter kategori
  final List<String> _filters = ['Semua', 'Pendidikan'];

  // Daftar semua merchant
  final List<Map<String, String>> _allMerchants = const [
    {
      'name': 'Qoorva',
      'category': 'Pendidikan',
      'logo': 'assets/images/logo_qoorva.png',
      'filter': 'Pendidikan',
    },
  ];

  List<Map<String, String>> get _filteredMerchants {
    if (_selectedFilter == 0) return _allMerchants; // Semua
    final filterKey = _filters[_selectedFilter];
    return _allMerchants
        .where((m) => m['filter'] == filterKey)
        .toList();
  }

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
            child: Column(
              children: [
                // Search bar + Filter tabs (fixed at top)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth > 600 ? screenWidth * 0.1 : 20.0,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      _buildSearchBar(),
                      const SizedBox(height: 16),
                      _buildFilterTabs(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                // Merchant grid (scrollable)
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal:
                          screenWidth > 600 ? screenWidth * 0.1 : 20.0,
                    ),
                    child: Column(
                      children: [
                        _buildMerchantGrid(),
                        const SizedBox(height: 120),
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

  /// Search bar
  Widget _buildSearchBar() {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 12),
          Icon(Icons.search, color: Colors.grey.shade400, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari Kupon',
                hintStyle:
                    TextStyle(color: Colors.grey.shade400, fontSize: 13),
                border: InputBorder.none,
                isDense: true,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Filter tab chips
  Widget _buildFilterTabs() {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final bool isActive = _selectedFilter == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = index),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFF7743DB)
                    : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isActive
                      ? const Color(0xFF7743DB)
                      : const Color(0xFFD1C4E9),
                  width: 1.5,
                ),
                boxShadow: isActive
                    ? [
                        BoxShadow(
                          color: const Color(0xFF7743DB)
                              .withValues(alpha: 0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                _filters[index],
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isActive
                      ? Colors.white
                      : const Color(0xFF1A1A2E),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Merchant grid using TukareenMerchantCard
  Widget _buildMerchantGrid() {
    final merchants = _filteredMerchants;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 160 / 150,
      ),
      itemCount: merchants.length,
      itemBuilder: (context, index) {
        final m = merchants[index];
        return TukareenMerchantCard(
          logoPath: m['logo']!,
          name: m['name']!,
          category: m['category']!,
          onTap: () {
            if (m['name'] == 'Qoorva') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TukareenQoorvaDetailScreen(),
                ),
              );
            }
          },
        );
      },
    );
  }
}
