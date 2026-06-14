import 'package:flutter/material.dart';

/// Reusable coupon/ticket card widget with two semicircle notches.
///
/// Matches the reference design exactly:
/// - White background
/// - Semicircle notch at left-center and right-center edges
/// - Lavender category tag chips
/// - Dark bold title, purple bold price
/// - Validity date + stock on the same line (grey)
/// - Centered purple pill "Beli Kupon" button
/// - Product image on the right
class TukareenKuponCard extends StatelessWidget {
  final List<String> tags;
  final String title;
  final String price;
  final String validUntil;
  final String stock;
  final String imagePath;
  final String buttonText;
  final VoidCallback? onBeli;

  const TukareenKuponCard({
    super.key,
    required this.tags,
    required this.title,
    required this.price,
    required this.validUntil,
    required this.stock,
    required this.imagePath,
    this.buttonText = 'Beli Kupon',
    this.onBeli,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _KuponNotchPainter(),
      child: ClipPath(
        clipper: _KuponNotchClipper(),
        child: Container(
          width: double.infinity,
          color: Colors.white,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ---- Left: text content ----
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 32,
                      top: 16,
                      bottom: 16,
                      right: 8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Tags
                        _buildTags(),
                        const SizedBox(height: 12),
                        // Title
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A1A2E),
                            height: 1.35,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        // Price
                        Text(
                          price,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF7743DB),
                          ),
                        ),
                        const SizedBox(height: 6),
                        // Validity + Stock — SAME LINE
                        Row(
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 12,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(width: 3),
                            Expanded(
                              child: Text(
                                'Berlaku hingga $validUntil',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey.shade500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Stok : $stock',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        // Button — aligned to the right, near the image
                        Align(
                          alignment: Alignment.centerRight,
                          child: SizedBox(
                            height: 26.14,
                            child: ElevatedButton(
                              onPressed: onBeli,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6C33DB),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                              ),
                              child: Text(
                                buttonText,
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // ---- Vertical dashed line separator ----
                CustomPaint(
                  painter: _DashedLinePainter(),
                  child: const SizedBox(width: 1),
                ),
                // ---- Right: product image ----
                SizedBox(
                  width: 130,
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                      color: const Color(0xFF1A1035),
                      child: const Center(
                        child: Icon(
                          Icons.book_rounded,
                          color: Colors.white54,
                          size: 36,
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
    );
  }

  /// Builds category tag chips with exact design specs
  Widget _buildTags() {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: tags.map((tag) {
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
            tag,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 10,
              color: Color(0xFF6C33DB),
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }).toList(),
    );
  }
}

// ============================================================
// NOTCH CLIPPER — two semicircle notches at left-center & right-center
// ============================================================
class _KuponNotchClipper extends CustomClipper<Path> {
  static const double _notchRadius = 20.0;
  static const double _cornerRadius = 14.0;

  @override
  Path getClip(Size size) {
    final double midY = size.height / 2;
    final double r = _notchRadius;
    final double cr = _cornerRadius;

    final path = Path();

    // Start: top-left corner (after corner radius)
    path.moveTo(0, cr);
    // Top-left rounded corner
    path.quadraticBezierTo(0, 0, cr, 0);
    // Top edge
    path.lineTo(size.width - cr, 0);
    // Top-right rounded corner
    path.quadraticBezierTo(size.width, 0, size.width, cr);

    // Right edge — go down to the notch
    path.lineTo(size.width, midY - r);
    // Right semicircle notch (cuts inward)
    path.arcToPoint(
      Offset(size.width, midY + r),
      radius: Radius.circular(r),
      clockwise: false,
    );
    // Continue right edge down
    path.lineTo(size.width, size.height - cr);
    // Bottom-right rounded corner
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - cr,
      size.height,
    );
    // Bottom edge
    path.lineTo(cr, size.height);
    // Bottom-left rounded corner
    path.quadraticBezierTo(0, size.height, 0, size.height - cr);

    // Left edge — go up to the notch
    path.lineTo(0, midY + r);
    // Left semicircle notch (cuts inward)
    path.arcToPoint(
      Offset(0, midY - r),
      radius: Radius.circular(r),
      clockwise: false,
    );
    // Continue left edge up
    path.lineTo(0, cr);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant _KuponNotchClipper oldClipper) => false;
}

// ============================================================
// NOTCH PAINTER — draws the shadow behind the clipped shape
// ============================================================
class _KuponNotchPainter extends CustomPainter {
  static const double _notchRadius = 20.0;
  static const double _cornerRadius = 14.0;

  @override
  void paint(Canvas canvas, Size size) {
    final double midY = size.height / 2;
    final double r = _notchRadius;
    final double cr = _cornerRadius;

    final path = Path();

    path.moveTo(0, cr);
    path.quadraticBezierTo(0, 0, cr, 0);
    path.lineTo(size.width - cr, 0);
    path.quadraticBezierTo(size.width, 0, size.width, cr);
    path.lineTo(size.width, midY - r);
    path.arcToPoint(
      Offset(size.width, midY + r),
      radius: Radius.circular(r),
      clockwise: false,
    );
    path.lineTo(size.width, size.height - cr);
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - cr,
      size.height,
    );
    path.lineTo(cr, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - cr);
    path.lineTo(0, midY + r);
    path.arcToPoint(
      Offset(0, midY - r),
      radius: Radius.circular(r),
      clockwise: false,
    );
    path.lineTo(0, cr);
    path.close();

    // Draw shadow
    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.25), 8.0, false);
  }

  @override
  bool shouldRepaint(covariant _KuponNotchPainter oldDelegate) => false;
}

// ============================================================
// DASHED LINE PAINTER — vertical dashed line between content & image
// ============================================================
class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD1C4E9)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    const double dashHeight = 5.0;
    const double dashGap = 4.0;
    double startY = 8.0;

    while (startY < size.height - 8.0) {
      canvas.drawLine(
        Offset(0, startY),
        Offset(0, startY + dashHeight),
        paint,
      );
      startY += dashHeight + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) => false;
}
