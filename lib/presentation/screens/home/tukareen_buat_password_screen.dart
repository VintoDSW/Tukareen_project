import 'package:flutter/material.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_background.dart';
import 'package:tukareen_app/presentation/widgets/splash_loading_screen.dart';
import 'package:tukareen_app/presentation/screens/pengguna_terdaftar/pengguna_terdaftar_home_screen.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_error_dialog.dart';
import 'package:tukareen_app/data/user_profile_data.dart';

class TukareenBuatPasswordScreen extends StatefulWidget {
  final String? userName;
  final String? profileImagePath;
  final String? email;
  final String? phone;
  final String? gender;
  final String? birthDate;
  
  const TukareenBuatPasswordScreen({
    super.key, 
    this.userName, 
    this.profileImagePath,
    this.email,
    this.phone,
    this.gender,
    this.birthDate,
  });

  @override
  State<TukareenBuatPasswordScreen> createState() =>
      _TukareenBuatPasswordScreenState();
}

class _TukareenBuatPasswordScreenState
    extends State<TukareenBuatPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _passwordError = false;
  bool _confirmPasswordError = false;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double horizontalPadding =
        screenWidth > 600 ? screenWidth * 0.1 : 24.0;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A2E)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Buat Kata Sandi',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A2E),
          ),
        ),
      ),
      body: SizedBox.expand(
        child: Stack(
          children: [
            const TukareenBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Buat Kata Sandi',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Silahkan buat kata sandi untuk akun Anda. Pastikan kata sandi Anda bersifat unik, dan aman, demi keamanan privasi akun Anda!',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Kata Sandi Baru
                        const Text(
                          'Kata Sandi Baru',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildTextField(
                          hint: 'Masukkan kata sandi baru',
                          controller: _passwordController,
                          isObscure: _obscurePassword,
                          onToggleObscure: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          hasError: _passwordError,
                          errorMessage: 'Kata sandi harus diisi',
                          onInteraction: () {
                            setState(() {
                              if (_passwordError) _passwordError = false;
                            });
                          },
                        ),

                        const SizedBox(height: 20),

                        // Konfirmasi Kata Sandi Baru
                        const Text(
                          'Konfirmasi Kata Sandi Baru',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildTextField(
                          hint: 'Ulangi kata sandi baru',
                          controller: _confirmPasswordController,
                          isObscure: _obscureConfirmPassword,
                          onToggleObscure: () {
                            setState(() {
                              _obscureConfirmPassword = !_obscureConfirmPassword;
                            });
                          },
                          hasError: _confirmPasswordError,
                          errorMessage: 'Konfirmasi kata sandi harus diisi',
                          onInteraction: () {
                            if (_confirmPasswordError) setState(() => _confirmPasswordError = false);
                          },
                        ),

                        const SizedBox(height: 24),

                        // Validation Rules Box
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8F5FE), // Light purple
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Kata sandi harus memiliki:',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              const SizedBox(height: 12),
                              _buildValidationRule(
                                text: 'Minimal 8 karakter',
                                isChecked: _passwordController.text.length >= 8,
                              ),
                              const SizedBox(height: 8),
                              _buildValidationRule(
                                text: 'Setidaknya 1 huruf kapital',
                                isChecked: _passwordController.text.contains(RegExp(r'[A-Z]')),
                              ),
                              const SizedBox(height: 8),
                              _buildValidationRule(
                                text: 'Setidaknya 1 angka',
                                isChecked: _passwordController.text.contains(RegExp(r'[0-9]')),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Registrasi Sekarang Button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _passwordError = _passwordController.text.trim().isEmpty;
                          _confirmPasswordError = _confirmPasswordController.text.trim().isEmpty;
                        });
                        
                        if (_passwordError || _confirmPasswordError) {
                          showTukareenErrorDialog(context);
                          return;
                        }

                        UserProfileData.instance.updateProfile(
                          name: widget.userName,
                          email: widget.email,
                          phone: widget.phone,
                          gender: widget.gender,
                          birthDate: widget.birthDate,
                          password: _passwordController.text,
                          imagePath: widget.profileImagePath,
                        );

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SplashLoadingScreen(
                              destination: TukareenPenggunaTerdaftarHomeScreen(
                                userName: widget.userName,
                                profileImagePath: widget.profileImagePath,
                                showRegisterSuccess: true,
                                showPromoPopup: true,
                              ),
                              message: 'Mempersiapkan beranda Anda...',
                            ),
                          ),
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7A45E5),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Registrasi Sekarang!',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
    required bool isObscure,
    required VoidCallback onToggleObscure,
    required bool hasError,
    required String errorMessage,
    required VoidCallback onInteraction,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB), // Very light grey
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: hasError ? Colors.red : Colors.grey.shade200, width: 1.5),
          ),
          child: TextField(
            controller: controller,
            obscureText: isObscure,
            onChanged: (value) => onInteraction(),
            onTap: onInteraction,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              color: Color(0xFF111827),
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFF9CA3AF),
                fontSize: 14,
              ),
              border: InputBorder.none,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: IconButton(
                  icon: Icon(
                    isObscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: const Color(0xFF9CA3AF),
                    size: 20,
                  ),
                  onPressed: onToggleObscure,
                ),
              ),
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 4),
            child: Text(
              errorMessage,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 11,
                color: Color(0xFFEF4444),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildValidationRule({required String text, required bool isChecked}) {
    return Row(
      children: [
        Icon(
          isChecked ? Icons.check_circle_outline : Icons.radio_button_unchecked,
          size: 18,
          color: isChecked ? const Color(0xFF7A45E5) : const Color(0xFF9CA3AF),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}
