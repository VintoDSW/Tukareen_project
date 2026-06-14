import 'package:flutter/material.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/home/tukareen_kupon_screen.dart';
import 'presentation/screens/home/tukareen_merchant_screen.dart';
import 'presentation/screens/home/tukareen_riwayat_screen.dart';
import 'presentation/screens/home/tukareen_akun_screen.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/widgets/tukareen_bottom_nav.dart'; // ← import widget nav baru

void main() {
  runApp(const TukareenApp());
}

class TukareenApp extends StatelessWidget {
  const TukareenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tukareen',
      theme: ThemeData(useMaterial3: true),
      home: const TukareenSplashScreen(),
    );
  }
}

// ============================================================
// MAIN SCREEN — satu Scaffold, satu bottom nav untuk semua tab
// ============================================================
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    TukareenHomeScreen(), // index 0 - Beranda
    TukareenMerchantScreen(), // index 1 - Merchant
    TukareenKuponScreen(), // index 2 - Kupon Saya (center)
    TukareenRiwayatScreen(), // index 3 - Riwayat
    TukareenAkunScreen(), // index 4 - Akun
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // --- Konten halaman ---
          Positioned.fill(
            child: IndexedStack(index: _currentIndex, children: _screens),
          ),

          // --- Bottom nav bar ---
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: TukareenBottomNav(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
            ),
          ),

          // --- Floating kupon circle (di atas nav bar, bisa di-tap) ---
          Positioned(
            bottom: 78 - 44,
            left: 0,
            right: 0,
            child: Center(
              child: TukareenKuponFloatingButton(
                isSelected: _currentIndex == 2,
                onTap: () => setState(() => _currentIndex = 2),
              ),
            ),
          ),


        ],
      ),
    );
  }
}

