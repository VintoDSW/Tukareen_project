import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../presentation/widgets/tukareen_background.dart';
import '../../../data/user_profile_data.dart';

class TukareenKonfirmasiPenukaranPointScreen extends StatelessWidget {
  final int totalPointRequired;

  const TukareenKonfirmasiPenukaranPointScreen({
    super.key,
    required this.totalPointRequired,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox.expand(
        child: Stack(
          children: [
            // Background Gradient (Bottom part)
            const TukareenBackground(),

          // Top Purple Curved Background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 250,
            child: ClipPath(
              clipper: _TopCurveClipper(),
              child: Container(
                color: const Color(0xFF6C33DB), // purple
              ),
            ),
          ),

          // Main Content
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 60, bottom: 24),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.topCenter,
                  children: [
                    // The White Card
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 44), // space for the coin to overlap
                      padding: const EdgeInsets.fromLTRB(20, 50, 20, 24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Konfirmasi Penukaran Point',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF6C33DB),
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Inter',
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Anda akan menukarkan poin Tukareen untuk mendapatkan\nkupon ini.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                              fontFamily: 'Inter',
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Details Box
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE4D9F8).withValues(alpha: 0.6), // light purple
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                _buildDetailRow('Kupon', 'E-Book Teknologi Multimedia Diskon 55%'),
                                const SizedBox(height: 12),
                                _buildDetailRow('Merchant', 'QOORVA', isValueBold: true),
                                const SizedBox(height: 16),
                                const _DashedDivider(),
                                const SizedBox(height: 16),
                                ListenableBuilder(
                                  listenable: UserProfileData.instance,
                                  builder: (context, _) {
                                    final points = UserProfileData.instance.points;
                                    return Column(
                                      children: [
                                        _buildDetailRow('Point Anda', '$points Points', isValueBold: true),
                                        const SizedBox(height: 12),
                                        _buildDetailRow(
                                          'Dibutuhkan',
                                          '- ${totalPointRequired.toString().replaceAll(RegExp(r'\B(?=(\d{3})+(?!\d))'), '.')} Points',
                                          isValueBold: true,
                                        ),
                                        const SizedBox(height: 16),
                                        const _DashedDivider(),
                                        const SizedBox(height: 16),
                                        _buildDetailRow(
                                          'Sisa Point Anda',
                                          '${(points - totalPointRequired).toString().replaceAll(RegExp(r'\B(?=(\d{3})+(?!\d))'), '.')} Points',
                                          isValueBold: true,
                                        ),
                                      ],
                                    );
                                  }
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Buttons
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => Navigator.pop(context),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: const Color(0xFF6C33DB),
                                    side: const BorderSide(color: Color(0xFF6C33DB)),
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text(
                                    'Batal',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (UserProfileData.instance.deductPoints(totalPointRequired)) {
                                      // Sukses, kembali ke beranda atau notif
                                      Navigator.of(context).popUntil((route) => route.isFirst);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Penukaran Kupon Berhasil!')),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Point tidak mencukupi!')),
                                      );
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF6C33DB),
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(vertical: 14),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text(
                                    'Tukarkan Point',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // The Coin Icon (overlapping top center)
                    Positioned(
                      top: 0,
                      child: Container(
                        padding: const EdgeInsets.all(8), // gap border width
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: const BoxDecoration(
                            color: Color(0xFF6C33DB), // Purple
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/icons/logo_t.svg', // T coin icon
                              width: 52,
                              height: 52,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isValueBold = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 3,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.black87,
              fontSize: 13,
              fontWeight: isValueBold ? FontWeight.w700 : FontWeight.w600,
              fontFamily: 'Inter',
            ),
          ),
        ),
      ],
    );
  }
}

class _TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 80);
    // Left curve downwards
    path.quadraticBezierTo(
      size.width * 0.25,
      size.height,
      size.width * 0.5,
      size.height - 20,
    );
    // Right curve upwards
    path.quadraticBezierTo(
      size.width * 0.75,
      size.height - 40,
      size.width,
      size.height - 80,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _DashedDivider extends StatelessWidget {
  const _DashedDivider();

  @override
  Widget build(BuildContext context) {
    const double dashWidth = 4.0;
    const double dashGap = 4.0;
    const Color color = Colors.grey;

    return LayoutBuilder(
      builder: (context, constraints) {
        final boxWidth = constraints.maxWidth;
        final dashCount = (boxWidth / (dashWidth + dashGap)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(color: color),
              ),
            );
          }),
        );
      },
    );
  }
}
