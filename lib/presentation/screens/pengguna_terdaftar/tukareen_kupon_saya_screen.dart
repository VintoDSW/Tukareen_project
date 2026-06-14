import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../presentation/widgets/tukareen_background.dart';
import '../home/tukareen_kupon_detail_info_screen.dart';
import 'tukareen_kupon_qr_screen.dart';

class TukareenKuponSayaScreen extends StatelessWidget {
  const TukareenKuponSayaScreen({super.key});

  // ── Color Palette ──────────────────────────────────────────────────────────
  static const Color _purplePrimary = Color(0xFF7A45E5);
  static const Color _textDark = Color(0xFF1A1A2E);
  static const Color _iconDark = Color(0xFF374151);

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double topPadding = MediaQuery.of(context).padding.top;
    final double bottomPadding = MediaQuery.of(context).padding.bottom;
    final double horizontalPadding = screenWidth > 600 ? screenWidth * 0.1 : 24.0;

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
                  ), // Using the same banner as the detail screen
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

                  // ── KUPON SAYA PILL ──────────────────────────────────────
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
                        'Kupon Saya',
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
                    child: _buildTicketCard(context),
                  ),

                  const SizedBox(height: 16),

                  // ── QR CODE CARD ─────────────────────────────────────
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Container(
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
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const TukareenKuponQrScreen(),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'QR Code',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  color: _textDark,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Center(
                                child: Image.asset(
                                  'assets/images/QR_QOORVA.png',
                                  width: 200,
                                  height: 200,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── SYARAT & KETENTUAN CARD ─────────────────────────
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Container(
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
                          Navigator.push(
                            context,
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
                            children: const [
                              Text(
                                'Syarat & Ketentuan Kupon',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: _textDark,
                                ),
                              ),
                              Icon(
                                Icons.chevron_right,
                                color: _iconDark,
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ── INSTRUCTION TEXT ───────────────────────────────
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: const Text(
                      'Tunjukkan E-Voucher ini kepada merchant untuk\nmengklaim produk Anda!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: _iconDark,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                    ),
                  ),

                  // Bottom breathing room so content isn't hidden by the fixed bottom bar
                  const SizedBox(height: 120),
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
            child: _buildBottomActions(screenWidth, bottomPadding, context),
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
  Widget _buildTicketCard(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── TOP SECTION (Light Purple) ──────────────────────────────
        _buildTopTicketSection(),

        // ── BOTTOM SECTION (Solid Purple) with overlapping DASHED DIVIDER ──────────────────────────────
        Stack(
          clipBehavior: Clip.none,
          children: [
            _buildBottomTicketSection(context),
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
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 20), // Removed progress bar, adjust padding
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomTicketSection(BuildContext context) {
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
          height: 115, // Match the requested container height
          padding: const EdgeInsets.symmetric(horizontal: 20),
          color: _purplePrimary, // Solid purple background as in design
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Kode Kupon :',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'QV00001',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Inter',
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () async {
                      await Clipboard.setData(const ClipboardData(text: 'QV00001'));
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Kode kupon telah berhasil disalin'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
                    child: SvgPicture.asset(
                      'assets/icons/copy_icon.svg',
                      width: 42,
                      height: 42,
                    ),
                  ),
                ],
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
  Widget _buildBottomActions(double screenWidth, double bottomPadding, BuildContext context) {
    final double hPad = screenWidth > 600 ? screenWidth * 0.1 : 20.0;

    return Container(
      // Add gradient background to ensure visibility over scroll content
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.0),
            Colors.white,
            Colors.white,
          ],
          stops: const [0.0, 0.4, 1.0],
        ),
      ),
      padding: EdgeInsets.fromLTRB(hPad, 32, hPad, bottomPadding + 16),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            // Kembali ke beranda
            Navigator.of(context).popUntil((route) => route.isFirst);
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
            'Kembali ke Beranda',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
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
