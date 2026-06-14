import 'package:flutter/material.dart';
import '../../../presentation/widgets/tukareen_background.dart';
import '../../../presentation/widgets/tukareen_kupon_card.dart';
import 'tukareen_daftar_kupon_digunakan_screen.dart';
import 'tukareen_daftar_kupon_kedaluarsa_screen.dart';
import 'tukareen_kupon_saya_screen.dart';

class TukareenDaftarKuponSayaScreen extends StatelessWidget {
  const TukareenDaftarKuponSayaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Kupon Saya',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            fontFamily: 'Inter',
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          const TukareenBackground(),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Custom Segmented Control
                Container(
                  height: 50,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF7A45E5), // Purple
                            borderRadius: BorderRadius.circular(16),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Aktif',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (context, animation1, animation2) => const TukareenDaftarKuponDigunakanScreen(),
                                transitionDuration: Duration.zero,
                                reverseTransitionDuration: Duration.zero,
                              ),
                            );
                          },
                          child: Container(
                            color: Colors.transparent,
                            alignment: Alignment.center,
                            child: const Text(
                              'Digunakan',
                              style: TextStyle(
                                color: Colors.black87,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (context, animation1, animation2) => const TukareenDaftarKuponKedaluarsaScreen(),
                                transitionDuration: Duration.zero,
                                reverseTransitionDuration: Duration.zero,
                              ),
                            );
                          },
                          child: Container(
                            color: Colors.transparent,
                            alignment: Alignment.center,
                            child: const Text(
                              'Kedaluarsa',
                              style: TextStyle(
                                color: Colors.black87,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // List of coupons
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _buildCouponCard(context),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponCard(BuildContext context) {
    return TukareenKuponCard(
      tags: const ['Qoorva', 'Pendidikan'],
      title: 'Kupon Diskon 55% E-Book Teknologi Multimedia Qoorva',
      price: 'Rp. 27,000',
      validUntil: '08 Agustus 2026',
      stock: '100/100',
      imagePath: 'assets/images/qoorva_TM_Ebook.jpg',
      buttonText: 'Kode Kupon : QV00001',
      onBeli: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const TukareenKuponSayaScreen(),
          ),
        );
      },
    );
  }
}
