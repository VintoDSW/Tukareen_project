import 'package:flutter/material.dart';

// ============================================================
// DATA MODEL: Info Terkini Slide
// ============================================================

enum InfoSlideType { news, banner, promo }

class InfoSlideData {
  final InfoSlideType type;
  final String image;
  final String? badge;
  final String? badgeType;
  final String? title;
  final String? subtitle;
  final String? caption;
  final String? overlayTitle;
  final String? overlaySubtitle;

  const InfoSlideData({
    required this.type,
    required this.image,
    this.badge,
    this.badgeType,
    this.title,
    this.subtitle,
    this.caption,
    this.overlayTitle,
    this.overlaySubtitle,
  });
}

// ============================================================
// PRESET DATA: Tukareen & E-book Qoorva
// ============================================================

/// Slide data milik Tukareen
const List<InfoSlideData> tukareenSlides = [
  InfoSlideData(
    type: InfoSlideType.promo,
    image: 'assets/images/tukareen_banner.png',
    badge: 'Tukareen',
    badgeType: 'Ajak Teman',
    title:
        'Yuk Pakai Aplikasi Tukareen!\nAjak Teman kamu, bisa tambah cuan!',
  ),
];

/// Slide data milik E-book Qoorva
const List<InfoSlideData> qoorvaEbookSlides = [
  InfoSlideData(
    type: InfoSlideType.promo,
    image: 'assets/images/promo_tukareen.png',
    badge: 'Qoorva',
    badgeType: 'Pendidikan',
    title:
        'Promo Terbatas! Raih diskon 55% E-Book Teknologi Multimedia di Qoorva, dapatkan diskonnya di Tukareen App!',
  ),
];

/// Gabungan semua slide Info Terkini
const List<InfoSlideData> allInfoSlides = [
  ...qoorvaEbookSlides,
  ...tukareenSlides,
];

// ============================================================
// WIDGET: TukareenInfoTerkini (Reusable Slider)
// ============================================================

class TukareenInfoTerkini extends StatefulWidget {
  /// Daftar slide yang ditampilkan
  final List<InfoSlideData> slides;

  /// Durasi per slide (detik), default 4
  final int slideDurationSeconds;

  /// Callback ketika slide di-tap
  final void Function(InfoSlideData slide)? onSlideTap;

  const TukareenInfoTerkini({
    super.key,
    required this.slides,
    this.slideDurationSeconds = 4,
    this.onSlideTap,
  });

  @override
  State<TukareenInfoTerkini> createState() => _TukareenInfoTerkiniState();
}

class _TukareenInfoTerkiniState extends State<TukareenInfoTerkini>
    with SingleTickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late AnimationController _progressController;

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.slideDurationSeconds),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          final next = (_currentPage + 1) % widget.slides.length;
          _pageController.animateToPage(
            next,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }
      });

    _progressController.forward();
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
    _progressController.reset();
    _progressController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slides = widget.slides;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 320,
          child: PageView.builder(
            controller: _pageController,
            itemCount: slides.length,
            onPageChanged: _onPageChanged,
            itemBuilder: (context, index) {
              final slide = slides[index];
              Widget card;
              switch (slide.type) {
                case InfoSlideType.news:
                  card = _buildNewsCard(slide);
                  break;
                case InfoSlideType.banner:
                  card = _buildBannerCard(slide);
                  break;
                case InfoSlideType.promo:
                  card = _buildPromoCard(slide);
                  break;
              }
              return GestureDetector(
                onTap: widget.onSlideTap != null
                    ? () => widget.onSlideTap!(slide)
                    : null,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: card,
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 12),

        // Progress dots
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(slides.length, (index) {
            final bool isActive = index == _currentPage;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 60,
              height: 5,
              decoration: BoxDecoration(
                color: const Color(0xFFD1C4E9),
                borderRadius: BorderRadius.circular(3),
              ),
              child: isActive
                  ? AnimatedBuilder(
                      animation: _progressController,
                      builder: (context, _) {
                        return FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: _progressController.value,
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF7743DB),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        );
                      },
                    )
                  : const SizedBox.shrink(),
            );
          }),
        ),
      ],
    );
  }

  // ============================================================
  // --- NEWS CARD ---
  // ============================================================
  Widget _buildNewsCard(InfoSlideData slide) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF7743DB).withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image section
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(18),
            ),
            child: Image.asset(
              slide.image,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(
                height: 180,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(18),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1A237E), Color(0xFF4A148C)],
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          slide.overlayTitle ?? '',
                          style: const TextStyle(
                            color: Colors.yellow,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          slide.overlaySubtitle ?? '',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Text section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  slide.title ?? '',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111827),
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (slide.badge != null)
                      _buildTag(slide.badge!, isPrimary: true),
                    if (slide.badge != null && slide.badgeType != null)
                      const SizedBox(width: 6),
                    if (slide.badgeType != null)
                      _buildTag(slide.badgeType!),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // --- PROMO CARD (E-book Qoorva style) ---
  // ============================================================
  Widget _buildPromoCard(InfoSlideData slide) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF7743DB).withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(18),
            ),
            child: Image.asset(
              slide.image,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(
                height: 180,
                color: Colors.grey[200],
                child: const Icon(
                  Icons.image,
                  color: Colors.grey,
                  size: 40,
                ),
              ),
            ),
          ),
          // Text + Tags
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  slide.title ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xFF111827),
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (slide.subtitle != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    slide.subtitle!,
                    style: const TextStyle(
                      color: Color(0xFFF8AA1E),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
                if (slide.badge != null || slide.badgeType != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (slide.badge != null)
                        _buildTag(slide.badge!, isPrimary: true),
                      if (slide.badge != null && slide.badgeType != null)
                        const SizedBox(width: 6),
                      if (slide.badgeType != null)
                        _buildTag(slide.badgeType!),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // --- BANNER CARD (Tukareen style) ---
  // ============================================================
  Widget _buildBannerCard(InfoSlideData slide) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF7743DB).withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.asset(
              slide.image,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(
                height: 220,
                color: Colors.grey[200],
                child: const Center(
                  child: Icon(Icons.image, color: Colors.grey, size: 40),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(
              slide.caption ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Color(0xFF111827),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // --- TAG WIDGET ---
  // ============================================================
  Widget _buildTag(String label, {bool isPrimary = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFFBF8FF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFF5B21CB),
          width: 0.5,
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 10,
          color: Color(0xFF6C33DB),
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
