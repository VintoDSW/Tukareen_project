import 'package:flutter/material.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_background.dart';
import 'package:tukareen_app/presentation/screens/home/tukareen_kupon_detail_info_screen.dart';
import '../pengguna_terdaftar/tukareen_konfirmasi_pembelian_screen.dart';
import '../pengguna_terdaftar/tukareen_pengguna_terdaftar_cart_screen.dart';

/// ──────────────────────────────────────────────────────────────────────────────
/// TukareenKuponDetailScreen
///
/// A pixel-perfect promotional coupon detail page matching the design.
/// ──────────────────────────────────────────────────────────────────────────────
class TukareenKuponDetailScreen extends StatefulWidget {
  const TukareenKuponDetailScreen({super.key});

  @override
  State<TukareenKuponDetailScreen> createState() =>
      _TukareenKuponDetailScreenState();
}

class _TukareenKuponDetailScreenState extends State<TukareenKuponDetailScreen> {
  // ── Color Palette ──────────────────────────────────────────────────────────
  static const Color _purplePrimary = Color(0xFF7A45E5);
  static const Color _orangeAccent = Color(0xFFF99B1C); // Orange button
  static const Color _textDark = Color(0xFF1A1A2E);
  static const Color _iconDark = Color(0xFF374151);

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double topPadding = MediaQuery.of(context).padding.top;
    final double bottomPadding = MediaQuery.of(context).padding.bottom;
    final double horizontalPadding = screenWidth > 600
        ? screenWidth * 0.1
        : 24.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. SCREEN BACKGROUND
          const TukareenBackground(),

          // 2. BANNER IMAGE (Fixed at the top)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 260, // Taller so the ticket overlaps it nicely
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    'assets/images/promo_tukareen.png',
                  ), // Ensure asset exists
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                // Subtle gradient overlay for better text readability
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.3),
                      Colors.transparent,
                      const Color(0xFFE8DDFB).withValues(alpha: 0.8),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // 3. SCROLLABLE CONTENT (Ticket & Details)
          Positioned.fill(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // Spacer to push the ticket down, creating the overlap effect over the banner
                  const SizedBox(height: 160),

                  // ── KUPON QOORVA PILL ──────────────────────────────────────
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Text(
                        'Kupon Qoorva',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _textDark,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── TICKET CARD ──────────────────────────────────────
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: _buildTicketCard(),
                  ),

                  const SizedBox(height: 16),

                  // ── DETAIL KUPON ──────────────────────────────────────
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: _buildDetailKupon(),
                  ),

                  // Bottom breathing room so content isn't hidden by the fixed bottom bar
                  const SizedBox(height: 140),
                ],
              ),
            ),
          ),

          // 4. OVERLAID APP BAR (Fixed at the top)
          Positioned(
            top: topPadding + 8,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCircleButton(
                  icon: Icons.arrow_back,
                  iconColor: _purplePrimary,
                  onTap: () => Navigator.of(context).pop(),
                ),
                _buildCircleButton(
                  icon: Icons.more_vert,
                  iconColor: _purplePrimary,
                  onTap: () {},
                ),
              ],
            ),
          ),

          // 5. FIXED BOTTOM ACTION BAR
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomActions(screenWidth, bottomPadding),
          ),
        ],
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // HELPER WIDGETS
  // ══════════════════════════════════════════════════════════════════════════

  Widget _buildCircleButton({
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // THE TICKET CARD WIDGET
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildTicketCard() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── TOP SECTION (Light Purple) ──────────────────────────────
        _buildTopTicketSection(),

        // ── BOTTOM SECTION (Solid Purple) with overlapping DASHED DIVIDER ──────────────────────────────
        Stack(
          clipBehavior: Clip.none,
          children: [
            _buildBottomTicketSection(),
            // Dashed line sits exactly at the junction (top: -1 centers the 2px height)
            const Positioned(
              top: -1,
              left: 0,
              right: 0,
              child: _DashedDivider(
                notchRadius: 24.0,
                dashWidth: 6.0,
                dashGap: 4.0,
                color: Color(0xFFBDBDBD),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTopTicketSection() {
    const double notchRadius = 24.0;
    const double cornerRadius = 16.0;

    return CustomPaint(
      painter: _TicketShadowPainter(
        notchRadius: notchRadius,
        cornerRadius: cornerRadius,
        isTopSection: true,
      ),
      child: ClipPath(
        clipper: TicketClipper(
          notchRadius: notchRadius,
          cornerRadius: cornerRadius,
          isTopSection: true,
        ),
        child: Container(
          width: double.infinity,
          color: Colors.white, // White background as in design
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 24),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFEFE7FF),
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Column(
              children: [
                const Text(
                  'Promo E-Book',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: _textDark,
                    height: 1.3,
                  ),
                ),
                const Text(
                  'Teknologi Multimedia',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: _textDark,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'DISKON 55%',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: _textDark,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Valid hingga 08 Agustus 2026 | 27 Points',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 16),
                _buildProgressBar(),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      '100',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: _purplePrimary,
                      ),
                    ),
                    Text(
                      ' / 100 Kupon tersedia',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomTicketSection() {
    const double notchRadius = 24.0;
    const double cornerRadius = 16.0;

    return CustomPaint(
      painter: _TicketShadowPainter(
        notchRadius: notchRadius,
        cornerRadius: cornerRadius,
        isTopSection: false,
      ),
      child: ClipPath(
        clipper: TicketClipper(
          notchRadius: notchRadius,
          cornerRadius: cornerRadius,
          isTopSection: false,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 36, 20, 36),
          color: _purplePrimary, // Solid purple background as in design
          child: const Center(
            child: Text(
              'Rp. 27.000',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 40,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Container(
      width: double.infinity,
      height: 6,
      decoration: BoxDecoration(
        color: const Color(0xFFDCD1ED),
        borderRadius: BorderRadius.circular(4),
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: 1.0, // 100% Full
        child: Container(
          decoration: BoxDecoration(
            color: _purplePrimary,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // DETAIL KUPON (Expandable)
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildDetailKupon() {
    return Container(
      width: double.infinity,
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
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const TukareenKuponDetailInfoScreen(),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Detail Kupon',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: _textDark,
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: _iconDark,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // FIXED BOTTOM ACTION BAR
  // ══════════════════════════════════════════════════════════════════════════
  Widget _buildBottomActions(double screenWidth, double bottomPadding) {
    final double hPad = screenWidth > 600 ? screenWidth * 0.1 : 20.0;

    return Container(
      padding: EdgeInsets.fromLTRB(hPad, 16, hPad, bottomPadding + 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Button 1: Full-width Solid Purple
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TukareenKonfirmasiPembelianScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _purplePrimary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Beli Sekarang',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Button 2: Full-width Solid Orange
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _showAddToCartDialog(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: _orangeAccent,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'Tambah ke keranjang',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  void _showAddToCartDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _AnimatedBagIcon(),
                const SizedBox(height: 24),
                const Text(
                  'Kupon telah ditambahkan di keranjang',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Kupon kamu telah berhasil disimpan di keranjang!\nCheck sekarang untuk melihat kupon kamu',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Close dialog
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TukareenPenggunaTerdaftarCartScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C33DB),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Lihat Keranjang Saya',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AnimatedBagIcon extends StatefulWidget {
  const _AnimatedBagIcon();

  @override
  State<_AnimatedBagIcon> createState() => _AnimatedBagIconState();
}

class _AnimatedBagIconState extends State<_AnimatedBagIcon> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 1.2).chain(CurveTween(curve: Curves.easeOut)), weight: 60),
      TweenSequenceItem(tween: Tween<double>(begin: 1.2, end: 1.0).chain(CurveTween(curve: Curves.elasticOut)), weight: 40),
    ]).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        width: 100,
        height: 100,
        decoration: const BoxDecoration(
          color: Color(0xFF6C33DB),
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.shopping_bag_outlined,
          color: Colors.white,
          size: 50,
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════════
// TicketClipper & Shadow Painter
// ════════════════════════════════════════════════════════════════════════════════
class TicketClipper extends CustomClipper<Path> {
  final double notchRadius;
  final double cornerRadius;
  final bool isTopSection;

  TicketClipper({
    this.notchRadius = 24.0,
    this.cornerRadius = 16.0,
    this.isTopSection = true,
  });

  @override
  Path getClip(Size size) {
    final double r = notchRadius;
    final double cr = cornerRadius;
    final path = Path();

    if (isTopSection) {
      path.moveTo(0, cr);
      path.quadraticBezierTo(0, 0, cr, 0);
      path.lineTo(size.width - cr, 0);
      path.quadraticBezierTo(size.width, 0, size.width, cr);
      path.lineTo(size.width, size.height - r);
      // Bottom-right quarter-circle notch (inward)
      path.arcToPoint(
        Offset(size.width - r, size.height),
        radius: Radius.circular(r),
        clockwise: false,
      );
      path.lineTo(r, size.height);
      // Bottom-left quarter-circle notch (inward)
      path.arcToPoint(
        Offset(0, size.height - r),
        radius: Radius.circular(r),
        clockwise: false,
      );
      path.lineTo(0, cr);
    } else {
      // Start at top-left notch end
      path.moveTo(0, r);
      path.lineTo(0, size.height - cr);
      path.quadraticBezierTo(0, size.height, cr, size.height);
      path.lineTo(size.width - cr, size.height);
      path.quadraticBezierTo(
        size.width,
        size.height,
        size.width,
        size.height - cr,
      );
      path.lineTo(size.width, r);
      // Top-right quarter-circle notch (inward)
      path.arcToPoint(
        Offset(size.width - r, 0),
        radius: Radius.circular(r),
        clockwise: true,
      );
      path.lineTo(r, 0);
      // Top-left quarter-circle notch (inward)
      path.arcToPoint(
        Offset(0, r),
        radius: Radius.circular(r),
        clockwise: true,
      );
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant TicketClipper oldClipper) =>
      oldClipper.notchRadius != notchRadius ||
      oldClipper.cornerRadius != cornerRadius ||
      oldClipper.isTopSection != isTopSection;
}

class _TicketShadowPainter extends CustomPainter {
  final double notchRadius;
  final double cornerRadius;
  final bool isTopSection;

  _TicketShadowPainter({
    this.notchRadius = 24.0,
    this.cornerRadius = 16.0,
    this.isTopSection = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final clipper = TicketClipper(
      notchRadius: notchRadius,
      cornerRadius: cornerRadius,
      isTopSection: isTopSection,
    );
    final path = clipper.getClip(size);
    // Lowered shadow opacity and elevation to perfectly match the soft design look
    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.15), 6.0, false);
  }

  @override
  bool shouldRepaint(covariant _TicketShadowPainter oldDelegate) => false;
}

class _DashedDivider extends StatelessWidget {
  final double notchRadius;
  final double dashWidth;
  final double dashGap;
  final Color color;

  const _DashedDivider({
    this.notchRadius = 24.0,
    this.dashWidth = 6.0,
    this.dashGap = 4.0,
    this.color = const Color(0xFFBDBDBD),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 2,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double totalWidth = constraints.maxWidth;
          final double startX = notchRadius + 8;
          final double endX = totalWidth - notchRadius - 8;
          final double usableWidth = endX - startX;
          final int dashCount = (usableWidth / (dashWidth + dashGap)).floor();

          return Row(
            children: [
              SizedBox(width: startX),
              ...List.generate(dashCount, (index) {
                return Padding(
                  padding: EdgeInsets.only(
                    right: index < dashCount - 1 ? dashGap : 0,
                  ),
                  child: Container(
                    width: dashWidth,
                    height: 1.5,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
