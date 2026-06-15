import 'package:flutter/material.dart';
import 'package:tukareen_app/presentation/screens/home/tukareen_register_screen.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_background.dart';
import 'package:tukareen_app/presentation/widgets/splash_loading_screen.dart';
import 'package:tukareen_app/presentation/screens/pengguna_terdaftar/pengguna_terdaftar_home_screen.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_error_dialog.dart';
import 'package:tukareen_app/presentation/screens/home/tukareen_forgot_password_screen.dart';
import 'package:tukareen_app/data/user_profile_data.dart';

class TukareenLoginScreen extends StatefulWidget {
  const TukareenLoginScreen({super.key});

  @override
  State<TukareenLoginScreen> createState() => _TukareenLoginScreenState();
}

class _TukareenLoginScreenState extends State<TukareenLoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;
  bool _emailError = false;
  String _emailErrorMessage = 'Email harus diisi';
  bool _passwordError = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double horizontalPadding = screenWidth > 600 ? screenWidth * 0.1 : 24.0;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A2E)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background
          const TukareenBackground(),
          
          // Content
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  // Logo
                  Transform.translate(
                    offset: const Offset(-12, 0),
                    child: Image.asset(
                      'assets/images/logo_tukareen.png',
                      width: 249,
                      height: 99,
                      fit: BoxFit.contain,
                      errorBuilder: (c, e, s) => const Text(
                        'tukareen',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF7A45E5),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Text Selamat Datang
                  const Text(
                    'Selamat Datang!',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Silahkan membuat akun atau masuk',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Form
                  _buildLabel('Email'),
                  const SizedBox(height: 8),
                  _buildTextField(
                    hint: 'Masukkan Email',
                    controller: _emailController,
                    errorMessage: _emailErrorMessage,
                    hasError: _emailError,
                    onInteraction: () {
                      if (_emailError) setState(() => _emailError = false);
                    },
                  ),
                  
                  const SizedBox(height: 20),
                  
                  _buildLabel('Kata Sandi'),
                  const SizedBox(height: 8),
                  _buildTextField(
                    hint: 'Masukkan Kata Sandi', 
                    controller: _passwordController,
                    isPassword: true,
                    errorMessage: 'Kata sandi harus diisi',
                    hasError: _passwordError,
                    onInteraction: () {
                      if (_passwordError) setState(() => _passwordError = false);
                    },
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Remember Me & Forgot Password
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: Checkbox(
                              value: _rememberMe,
                              onChanged: (value) {
                                setState(() {
                                  _rememberMe = value ?? false;
                                });
                              },
                              activeColor: const Color(0xFF7A45E5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              side: const BorderSide(color: Colors.grey),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Remember me',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              color: Color(0xFF4B5563),
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const TukareenForgotPasswordScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Forgot Password ?',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF7A45E5),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Masuk Button
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          final emailText = _emailController.text.trim();
                          if (emailText.isEmpty) {
                            _emailError = true;
                            _emailErrorMessage = 'Email harus diisi';
                          } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(emailText)) {
                            _emailError = true;
                            _emailErrorMessage = 'Format email tidak valid';
                          } else {
                            _emailError = false;
                          }
                          _passwordError = _passwordController.text.trim().isEmpty;
                        });
                        if (_emailError || _passwordError) {
                          showTukareenErrorDialog(context);
                          return;
                        }

                        UserProfileData.instance.updateProfile(
                          email: _emailController.text.trim(),
                          password: _passwordController.text,
                        );

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SplashLoadingScreen(
                              destination: TukareenPenggunaTerdaftarHomeScreen(
                                showRegisterSuccess: false,
                                showPromoPopup: true,
                              ),
                              message: 'Sedang masuk...',
                            ),
                          ),
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7743DB),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.all(10),
                      ),
                      child: const Text(
                        'Masuk',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Divider Atau
                  Row(
                    children: [
                      Expanded(
                        child: Divider(color: Colors.grey.shade300, thickness: 1),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          'Atau',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(color: Colors.grey.shade300, thickness: 1),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Google Button
                  Container(
                    width: double.infinity,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFEFF0F6), width: 1),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(244, 245, 250, 0.60),
                          offset: Offset(0, -3),
                          blurRadius: 6,
                          blurStyle: BlurStyle.inner,
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SplashLoadingScreen(
                                destination: TukareenPenggunaTerdaftarHomeScreen(
                                  showRegisterSuccess: false,
                                  showPromoPopup: true,
                                ),
                                message: 'Menghubungkan ke Google...',
                              ),
                            ),
                            (route) => false,
                          );
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildGoogleIcon(),
                              const SizedBox(width: 10),
                              const Text(
                                'Lanjut dengan Google',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF111827),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 48),
                  
                  // Daftar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Belum memiliki akun? ',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const TukareenRegisterScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Daftar',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF7A45E5),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF4B5563),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hint, 
    required TextEditingController controller, 
    bool isPassword = false, 
    String? errorMessage,
    required bool hasError,
    required VoidCallback onInteraction,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: hasError ? Colors.red : Colors.grey.shade200, width: 1.5),
          ),
          child: TextField(
            controller: controller,
            onChanged: (value) => onInteraction(),
            onTap: onInteraction,
            obscureText: isPassword ? _obscurePassword : false,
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
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              suffixIcon: isPassword
                  ? IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: const Color(0xFF9CA3AF),
                        size: 20,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    )
                  : null,
            ),
          ),
        ),
        if (hasError && errorMessage != null)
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

  Widget _buildGoogleIcon() {
    return Image.asset(
      'assets/images/logo_google_trans.png',
      width: 20,
      height: 20,
    );
  }
}
