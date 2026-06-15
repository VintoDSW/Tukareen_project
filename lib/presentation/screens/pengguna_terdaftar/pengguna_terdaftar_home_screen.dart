import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io';
import '../../../presentation/widgets/tukareen_kupon_card.dart';
import '../../../presentation/widgets/tukareen_info_terkini.dart';
import '../../../presentation/widgets/tukareen_background.dart';
import '../home/tukareen_kupon_detail_screen.dart';
import 'tukareen_pengguna_terdaftar_notifikasi_screen.dart';

import '../home/tukareen_eksplore_kupon_screen.dart';
import 'tukareen_pengguna_terdaftar_cart_screen.dart';
import '../../../presentation/widgets/tukareen_bottom_nav.dart';
import '../../../presentation/widgets/tukareen_register_success_dialog.dart';
import '../../../presentation/widgets/tukareen_promo_popup.dart';
import '../../../presentation/widgets/tukareen_big_promo_dialog.dart';
import 'pengguna_terdaftar_merchant_screen.dart';
import 'pengguna_terdaftar_kupon_screen.dart';
import 'pengguna_terdaftar_riwayat_screen.dart';
import 'pengguna_terdaftar_akun_screen.dart';
import 'tukareen_promo_screen.dart';
import 'tukareen_ajak_teman_screen.dart';
import 'tukareen_bonus_harian_screen.dart';
import 'tukareen_beri_point_screen.dart';
import 'tukareen_kupon_qr_screen.dart';
import 'tukareen_profile_saya_screen.dart';

import '../../../data/user_profile_data.dart';

class TukareenPenggunaTerdaftarHomeScreen extends StatefulWidget {
  final String? userName;
  final String? profileImagePath;
  final bool showRegisterSuccess;
  final bool showPromoPopup;
  const TukareenPenggunaTerdaftarHomeScreen({
    super.key,
    this.userName,
    this.profileImagePath,
    this.showRegisterSuccess = false,
    this.showPromoPopup = false,
  });

  @override
  State<TukareenPenggunaTerdaftarHomeScreen> createState() =>
      _TukareenPenggunaTerdaftarHomeScreenState();
}

class _TukareenPenggunaTerdaftarHomeScreenState
    extends State<TukareenPenggunaTerdaftarHomeScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Use widget parameters to initialize profile if it's the first time
    if (widget.userName != null && widget.userName!.isNotEmpty) {
      UserProfileData.instance.name = widget.userName!;
    }
    if (widget.profileImagePath != null && widget.profileImagePath!.isNotEmpty) {
      UserProfileData.instance.imagePath = widget.profileImagePath;
    }
    if (widget.showRegisterSuccess) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showTukareenRegisterSuccessDialog(context);
        if (widget.showPromoPopup) {
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) showTukareenBigPromoDialog(context);
          });
        }
      });
    } else if (widget.showPromoPopup) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showTukareenBigPromoDialog(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    const double badgeW = 100.0;
    final double badgeCenterX = screenWidth * 4 / 5;

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: [
              _buildBeranda(),
              const TukareenPenggunaTerdaftarMerchantScreen(),
              const TukareenPenggunaTerdaftarKuponScreen(),
              const TukareenPenggunaTerdaftarRiwayatScreen(),
              const TukareenPenggunaTerdaftarAkunScreen(),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: TukareenBottomNav(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
            ),
          ),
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
          if (_currentIndex == 0)
            Positioned(
              bottom: 78 - 6,
              left: badgeCenterX - (badgeW / 2),
              child: TukareenPromoBadge(
                badgeSize: PromoBadgeSize.large,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TukareenPromoScreen(),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBeranda() {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        const TukareenBackground(),
        SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth > 600 ? screenWidth * 0.1 : 20.0,
              vertical: 20.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                  const SizedBox(height: 20),
                  _buildPointsCard(screenWidth),
                  const SizedBox(height: 28),
                  _buildActionGrid(context),
                  const SizedBox(height: 32),

                  const Text(
                    'Info Terkini!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TukareenInfoTerkini(
                    slides: allInfoSlides,
                    onSlideTap: (slide) {
                      if (slide.badge == 'Qoorva') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TukareenKuponDetailScreen(),
                          ),
                        );
                      }
                    },
                  ),

                  const SizedBox(height: 32),
                  _buildSectionTitle(
                    'Kupon Terkini',
                    onSeeAll: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TukareenEksploreKuponScreen(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TukareenKuponCard(
                    tags: const ['Qoorva', 'Pendidikan'],
                    title:
                        'Kupon Diskon 55% E-Book Teknologi Multimedia Qoorva',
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
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      );
  }

  Widget _buildHeader() {
    return ListenableBuilder(
      listenable: UserProfileData.instance,
      builder: (context, _) {
        final profile = UserProfileData.instance;
        return Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TukareenProfileSayaScreen(),
                    ),
                  );
                },
                behavior: HitTestBehavior.opaque,
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey[200],
                        border: Border.all(color: const Color(0xFF6A35FF), width: 0.5),
                      ),
                      child: ClipOval(
                        child: profile.imagePath != null
                            ? (kIsWeb
                                  ? Image.network(
                                      profile.imagePath!,
                                      fit: BoxFit.cover,
                                      width: 44,
                                      height: 44,
                                      errorBuilder: (c, e, s) => Container(
                                        color: Colors.grey[200],
                                        child: const Icon(Icons.person, color: Colors.grey),
                                      ),
                                    )
                                  : Image.file(
                                      File(profile.imagePath!),
                                      fit: BoxFit.cover,
                                      width: 44,
                                      height: 44,
                                      errorBuilder: (c, e, s) => Container(
                                        color: Colors.grey[200],
                                        child: const Icon(Icons.person, color: Colors.grey),
                                      ),
                                    ))
                            : Image.asset(
                                'assets/images/unknown_profile.jpg',
                                fit: BoxFit.cover,
                                width: 44,
                                height: 44,
                                errorBuilder: (c, e, s) => Container(
                                  color: Colors.grey[200],
                                  child: const Icon(Icons.person, color: Colors.grey),
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Halo,',
                            style: TextStyle(fontSize: 12, color: Colors.black54),
                          ),
                          Text(
                            profile.name.isNotEmpty == true
                                ? profile.name
                                : 'Pengguna Terdaftar',
                            style: const TextStyle(
                              color: Color(0xFF141217),
                              fontFamily: 'Inter',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TukareenPenggunaTerdaftarCartScreen()),
            );
          },
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.black.withValues(alpha: 0.08),
                width: 1,
              ),
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/bag.svg',
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF374151),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const TukareenPenggunaTerdaftarNotifikasiScreen(),
              ),
            );
          },
          child: SizedBox(
            width: 40,
            height: 40,
            child: Stack(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.black.withValues(alpha: 0.08),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/bell.svg',
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF374151),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
      }
    );
  }

  Widget _buildPointsCard(double screenWidth) {
    return ListenableBuilder(
      listenable: UserProfileData.instance,
      builder: (context, _) {
        final profile = UserProfileData.instance;
        return Container(
          width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 18, 16, 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFFFCB351), Color(0xFFF99B1C)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFCB351).withValues(alpha: 0.45),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tukareen Point Kamu :',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      'assets/icons/logo_t.svg',
                      width: 50,
                      height: 50,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${profile.points}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: screenWidth > 400 ? 42 : 32,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const TukareenBeriPointScreen(),
                ),
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.28),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/icons/gift.svg',
                      width: 30,
                      height: 30,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Beri Point',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
      }
    );
  }

  Widget _buildActionGrid(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionItem(
          context,
          iconWidget: const Icon(
            Icons.confirmation_num_rounded,
            color: Color(0xFF7743DB),
            size: 26,
          ),
          label: 'Beli Kupon',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TukareenEksploreKuponScreen(),
            ),
          ),
        ),
        _buildActionItem(
          context,
          iconWidget: const Icon(
            Icons.people_alt_rounded,
            color: Color(0xFF7743DB),
            size: 26,
          ),
          label: 'Ajak Teman',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TukareenAjakTemanScreen(),
            ),
          ),
        ),
        _buildActionItem(
          context,
          iconWidget: const Icon(
            Icons.qr_code_scanner_rounded,
            color: Color(0xFF7743DB),
            size: 26,
          ),
          label: 'Scan QR',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TukareenKuponQrScreen(),
            ),
          ),
        ),
        _buildActionItem(
          context,
          iconWidget: const Icon(
            Icons.emoji_events_rounded,
            color: Color(0xFF7743DB),
            size: 26,
          ),
          label: 'Bonus Harian',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TukareenBonusHarianScreen(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionItem(
    BuildContext context, {
    required Widget iconWidget,
    required String label,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 64,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFEDE7F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(child: iconWidget),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF374151),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, {VoidCallback? onSeeAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111827),
          ),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: const Text(
            'Lihat Semua',
            style: TextStyle(
              color: Color(0xFF5B21CB),
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
