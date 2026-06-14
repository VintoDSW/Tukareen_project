import 'package:flutter/material.dart';
import 'package:tukareen_app/presentation/widgets/splash_loading_screen.dart';
import 'package:tukareen_app/main.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_background.dart';

class OpeningScreen extends StatefulWidget {
  const OpeningScreen({super.key});

  @override
  State<OpeningScreen> createState() => _OpeningScreenState();
}

class _OpeningScreenState extends State<OpeningScreen>
    with SingleTickerProviderStateMixin {
  final int _totalPages = 3;
  late PageController _pageController;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero).animate(
          CurvedAnimation(parent: _fadeController, curve: Curves.easeOutCubic),
        );

    _fadeController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _onLewati() {
    _navigateToHome();
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const SplashLoadingScreen(
              destination: MainScreen(),
              loadingDuration: Duration(seconds: 3),
            ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  // Onboarding page data: image, title, description per page
  static const List<Map<String, String>> _pages = [
    {
      'image': 'assets/images/Screen_opening.png',
      'title': 'Hello, Selamat Datang',
      'description':
          'Raih berbagai keuntungan, belanja\nlebih hemat dan bergabung bersama\nkonsumen cerdas lainnya hanya di Tukareen!',
    },
    {
      'image': 'assets/images/Screen_opening1_new.png',
      'title': 'Banyak Promo Menarik',
      'description':
          'Aplikasi Tukareen menyediakan berbagai\npromo kupon menarik yang sayang\napabila kamu lewati',
    },
    {
      'image': 'assets/images/Screen_opening2.png',
      'title': 'Tersedia berbagai Kupon',
      'description':
          'Banyak merchant yang telah berkolaborasi\ndengan Tukareen yang siap menemani kamu\nbelanja tanpa khawatir dompet kosong',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Stack(
            children: [
              // ── Background Gradient ──
              const TukareenBackground(),

              // ── PageView ──
              PageView.builder(
                controller: _pageController,
                itemCount: _totalPages,
                itemBuilder: (context, index) {
                  final content = _pages[index];
                  return Stack(
                    children: [
                      // ── Phone mockup ──
                      Positioned(
                        top: screenHeight * 0.12,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: SizedBox(
                            height: screenHeight * 0.65,
                            child: Image.asset(
                              content['image']!,
                              fit: BoxFit.contain,
                              alignment: Alignment.topCenter,
                            ),
                          ),
                        ),
                      ),

                      // ── Bottom white card ──
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x1A000000),
                                blurRadius: 20,
                                offset: Offset(0, -4),
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              24,
                              16,
                              24,
                              MediaQuery.of(context).padding.bottom + 24,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Drag handle
                                Container(
                                  width: 50,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFD9D9D9),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                const SizedBox(height: 28),

                                // Title
                                Text(
                                  content['title']!,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1A1A2E),
                                    height: 1.3,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 14),

                                // Description
                                Text(
                                  content['description']!,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF6B6B80),
                                    height: 1.6,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 28),

                                // Page indicator dots
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(_totalPages, (dotIndex) {
                                    final isActive = dotIndex == index;
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                        vertical: 8,
                                      ),
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 300),
                                        curve: Curves.easeInOut,
                                        width: isActive ? 24 : 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: isActive
                                              ? const Color(0xFF7743DB)
                                              : const Color(0xFFD9D9D9),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                                const SizedBox(height: 32),

                                // Buttons row
                                Row(
                                  children: [
                                    // Lewati
                                    Expanded(
                                      child: SizedBox(
                                        height: 48,
                                        child: OutlinedButton(
                                          onPressed: _onLewati,
                                          style: OutlinedButton.styleFrom(
                                            side: const BorderSide(
                                              color: Color(0xFFD4B8F0),
                                              width: 1.5,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(25),
                                            ),
                                            foregroundColor: const Color(0xFF7743DB),
                                          ),
                                          child: const Text(
                                            'Lewati',
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    // Lanjut / Mulai
                                    Expanded(
                                      child: SizedBox(
                                        height: 48,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            if (index < _totalPages - 1) {
                                              _pageController.nextPage(
                                                duration: const Duration(milliseconds: 300),
                                                curve: Curves.easeInOut,
                                              );
                                            } else {
                                              _navigateToHome();
                                            }
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(0xFF7743DB),
                                            foregroundColor: Colors.white,
                                            elevation: 0,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(25),
                                            ),
                                          ),
                                          child: Text(
                                            index == _totalPages - 1 ? 'Mulai' : 'Lanjut',
                                            style: const TextStyle(
                                              fontFamily: 'Inter',
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
