import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../widgets/tukareen_background.dart';
import 'tukareen_login_request_screen.dart';

class TukareenAkunScreen extends StatelessWidget {
  const TukareenAkunScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // --- BACKGROUND GRADIENT ---
          const TukareenBackground(),

          // --- KONTEN ---
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 600 ? screenWidth * 0.1 : 20.0,
                vertical: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBonusBanner(context),
                  const SizedBox(height: 28),

                  _buildSectionLabel('Kelola Akun'),
                  const SizedBox(height: 10),
                  _buildMenuGroup([
                    _buildMenuItem(
                      icon: Icons.person_outline_rounded,
                      label: 'Profile Saya',
                      onTap: () => _navigateToLoginRequest(context),
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.confirmation_num_rounded,
                      label: 'Tentang Aplikasi Tukareen',
                      onTap: () => _navigateToLoginRequest(context),
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.credit_card_rounded,
                      label: 'Metode Pembayaran',
                      onTap: () => _navigateToLoginRequest(context),
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.language_rounded,
                      label: 'Bahasa',
                      trailing: const Text(
                        'Indonesia',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF9CA3AF),
                        ),
                      ),
                      onTap: () => _navigateToLoginRequest(context),
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.notifications_outlined,
                      label: 'Notifikasi',
                      onTap: () => _navigateToLoginRequest(context),
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.help_outline_rounded,
                      label: 'Pusat Bantuan',
                      onTap: () => _navigateToLoginRequest(context),
                    ),
                    _buildMenuDivider(),
                    _buildMenuItem(
                      icon: Icons.shield_outlined,
                      label: 'Kebijakan Privasi',
                      onTap: () => _navigateToLoginRequest(context),
                    ),
                  ]),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToLoginRequest(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TukareenLoginRequestScreen()),
    );
  }

  Widget _buildBonusBanner(BuildContext context) {
    return GestureDetector(
      onTap: () => _navigateToLoginRequest(context),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF9B6FE0), Color(0xFF5B21CB)],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF7743DB).withValues(alpha: 0.35),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/gift.svg',
                  width: 26,
                  height: 26,
                ),
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pengingat Bonus Harian!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Jangan lupa klaim bonus hari ini!',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white, size: 24),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSectionLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Color(0xFF111827),
      ),
    );
  }

  Widget _buildMenuGroup(List<Widget> children) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFEDE7F6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Icon(icon, color: const Color(0xFF7743DB), size: 20),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111827),
                ),
              ),
            ),
            trailing ??
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF9CA3AF),
                  size: 22,
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 68,
      endIndent: 0,
      color: Color(0xFFF3F4F6),
    );
  }


}
