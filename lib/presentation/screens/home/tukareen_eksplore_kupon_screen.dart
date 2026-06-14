import 'package:flutter/material.dart';
import '../../../presentation/widgets/tukareen_background.dart';
import '../../../presentation/widgets/tukareen_kupon_card.dart';
import 'tukareen_kupon_detail_screen.dart';

class TukareenEksploreKuponScreen extends StatefulWidget {
  const TukareenEksploreKuponScreen({super.key});

  @override
  State<TukareenEksploreKuponScreen> createState() => _TukareenEksploreKuponScreenState();
}

class _TukareenEksploreKuponScreenState extends State<TukareenEksploreKuponScreen> {
  int _selectedCategoryIndex = 0;
  final List<String> _categories = ['Semua', 'Pendidikan'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Background
          const TukareenBackground(),

          // Main Content
          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                // Custom App Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back, color: Color(0xFF141217), size: 28),
                      ),
                      const Expanded(
                        child: Text(
                          'Eksplore Kupon',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF141217),
                          ),
                        ),
                      ),
                      const SizedBox(width: 28), // balance the back button
                    ],
                  ),
                ),
                
                // Search Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Container(
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.black.withValues(alpha: 0.05),
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Cari Kupon',
                        hintStyle: const TextStyle(
                          color: Colors.black38,
                          fontFamily: 'Inter',
                          fontSize: 14,
                        ),
                        prefixIcon: const Icon(Icons.search, color: Colors.black38, size: 20),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                    ),
                  ),
                ),

                // Categories
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: List.generate(_categories.length, (index) {
                      final isSelected = _selectedCategoryIndex == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategoryIndex = index;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFF8B5CF6) : const Color(0xFFE6DDFE),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _categories[index],
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isSelected ? Colors.white : const Color(0xFF141217),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),

                const SizedBox(height: 24),

                // Coupon Card List
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Column(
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
}
