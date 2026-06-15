import 'dart:io';
import 'dart:ui' as dart_ui;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_background.dart';
import 'package:tukareen_app/presentation/screens/home/tukareen_buat_password_screen.dart';
import 'package:tukareen_app/presentation/widgets/tukareen_error_dialog.dart';
import 'package:tukareen_app/presentation/screens/home/tukareen_login_screen.dart';

class TukareenRegisterScreen extends StatefulWidget {
  const TukareenRegisterScreen({super.key});

  @override
  State<TukareenRegisterScreen> createState() => _TukareenRegisterScreenState();
}

class _TukareenRegisterScreenState extends State<TukareenRegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  bool _obscurePassword = true;
  bool _nameError = false;
  bool _emailError = false;
  String _emailErrorMessage = 'Email harus diisi';
  bool _genderError = false;
  bool _dateError = false;
  bool _phoneError = false;
  bool _imageError = false;
  String? _selectedGender;
  DateTime? _selectedDate;
  final TextEditingController _dateController = TextEditingController();

  // Image picker
  final ImagePicker _imagePicker = ImagePicker();
  XFile? _pickedImage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickImageFromGallery() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 85,
    );
    if (image != null) {
      setState(() => _pickedImage = image);
    }
  }

  Future<void> _pickImageFromCamera() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 85,
    );
    if (image != null) {
      setState(() => _pickedImage = image);
    }
  }

  void _showImagePickerSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.8),
      builder: (ctx) {
        return BackdropFilter(
          filter: dart_ui.ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Material(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Pilih Sumber Foto',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 20),
              // Camera option
              ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                horizontalTitleGap: 16,
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF7743DB).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.camera_alt_rounded,
                      color: Color(0xFF7743DB), size: 24),
                ),
                title: const Text('Ambil Foto',
                    style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 15)),
                subtitle: const Text('Gunakan kamera untuk mengambil foto',
                    style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        color: Color(0xFF9CA3AF))),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickImageFromCamera();
                },
              ),
              const Divider(height: 1),
              // Gallery option
              ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                horizontalTitleGap: 16,
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF7743DB).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.photo_library_rounded,
                      color: Color(0xFF7743DB), size: 24),
                ),
                title: const Text('Pilih dari Galeri',
                    style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 15)),
                subtitle: const Text('Pilih foto yang sudah ada di galeri',
                    style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 12,
                        color: Color(0xFF9CA3AF))),
                onTap: () {
                  Navigator.pop(ctx);
                  _pickImageFromGallery();
                },
              ),
              if (_pickedImage != null) ...[
                const Divider(height: 1),
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
                  horizontalTitleGap: 16,
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.delete_outline_rounded,
                        color: Colors.red.shade400, size: 24),
                  ),
                  title: const Text('Hapus Foto',
                      style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: Colors.red)),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() => _pickedImage = null);
                  },
                ),
              ],
              const SizedBox(height: 16),
            ],
          ), // Column
          ), // Padding
          ), // Material
        ); // BackdropFilter
      },
    );
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF7743DB),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF111827),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _dateController.text =
            '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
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

                  // Title
                  const Text(
                    'Daftarkan Diri!',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Silahkan membuat akun untuk masuk',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 14,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Nama Lengkap
                  _buildLabel('Nama Lengkap'),
                  const SizedBox(height: 8),
                  _buildTextField(
                    hint: 'Masukkan Nama Lengkap',
                    controller: _nameController,
                    errorMessage: 'Nama lengkap harus diisi',
                    hasError: _nameError,
                    onInteraction: () {
                      if (_nameError) setState(() => _nameError = false);
                    },
                  ),

                  const SizedBox(height: 20),

                  // Email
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

                  // Gender
                  _buildLabel('Gender'),
                  const SizedBox(height: 8),
                  _buildGenderDropdown(),

                  const SizedBox(height: 20),

                  // Tanggal Lahir
                  _buildLabel('Tanggal Lahir'),
                  const SizedBox(height: 8),
                  _buildDateField(),

                  const SizedBox(height: 20),

                  // Nomor Telepon
                  _buildLabel('Nomor Telepon'),
                  const SizedBox(height: 8),
                  _buildPhoneField(),

                  const SizedBox(height: 20),

                  // Unggah Gambar
                  _buildLabel('Unggah Gambar'),
                  const SizedBox(height: 8),
                  _buildUploadField(),

                  const SizedBox(height: 32),

                  // Daftar Button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _nameError = _nameController.text.trim().isEmpty;
                          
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
                          
                          _genderError = _selectedGender == null;
                          _dateError = _selectedDate == null;
                          _phoneError = _phoneController.text.trim().isEmpty;
                          _imageError = _pickedImage == null;
                        });
                        if (_nameError || _emailError || _genderError || _dateError || _phoneError || _imageError) {
                          showTukareenErrorDialog(context);
                          return;
                        }
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => TukareenBuatPasswordScreen(
                              userName: _nameController.text.trim(),
                              email: _emailController.text.trim(),
                              phone: _phoneController.text.trim(),
                              gender: _selectedGender,
                              birthDate: _dateController.text,
                              profileImagePath: _pickedImage?.path,
                            ),
                          ),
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
                        'Lanjut',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Sudah memiliki akun? Masuk
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Sudah memiliki akun?  ',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const TukareenLoginScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Masuk',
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
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              suffixIcon: isPassword
                  ? Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: const Color(0xFF9CA3AF),
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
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

  Widget _buildGenderDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _genderError ? Colors.red : Colors.grey.shade200, width: 1.5),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: _selectedGender,
            hint: const Text(
              'Pilih Gender',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Color(0xFF9CA3AF),
                fontSize: 14,
              ),
            ),
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              color: Color(0xFF111827),
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            icon: const Padding(
              padding: EdgeInsets.only(right: 8),
              child: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Color(0xFF9CA3AF),
                size: 24,
              ),
            ),
            dropdownColor: Colors.white,
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              if (_genderError) setState(() => _genderError = false);
            },
            items: const [
              DropdownMenuItem(value: 'Laki-laki', child: Text('Laki-laki')),
              DropdownMenuItem(value: 'Perempuan', child: Text('Perempuan')),
            ],
            onChanged: (value) {
              setState(() {
                _selectedGender = value;
                if (_genderError) _genderError = false;
              });
            },
          ),
        ),
        if (_genderError)
          const Padding(
            padding: EdgeInsets.only(top: 4, left: 4),
            child: Text(
              'Gender harus diisi',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11,
                color: Color(0xFFEF4444),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            if (_dateError) setState(() => _dateError = false);
            _pickDate();
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _dateError ? Colors.red : Colors.grey.shade200, width: 1.5),
            ),
            child: AbsorbPointer(
              child: TextField(
                controller: _dateController,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14,
                  color: Color(0xFF111827),
                ),
                decoration: const InputDecoration(
                  hintText: 'Pilih Tanggal Lahir',
                  hintStyle: TextStyle(
                    fontFamily: 'Inter',
                    color: Color(0xFF9CA3AF),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  suffixIcon: Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Icon(
                      Icons.calendar_today_outlined,
                      color: Color(0xFF9CA3AF),
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (_dateError)
          const Padding(
            padding: EdgeInsets.only(top: 4, left: 4),
            child: Text(
              'Tanggal lahir harus diisi',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11,
                color: Color(0xFFEF4444),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _phoneError ? Colors.red : Colors.grey.shade200, width: 1.5),
          ),
          child: Row(
            children: [
              // Country code prefix
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Indonesia flag emoji
                    const Text(
                      '🇮🇩',
                      style: TextStyle(fontSize: 20),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.grey.shade500,
                      size: 20,
                    ),
                  ],
                ),
              ),
              // Divider line
              Container(
                height: 24,
                width: 1,
                color: Colors.grey.shade200,
              ),
              // Phone number input
              Expanded(
                child: TextField(
                  controller: _phoneController,
                  onChanged: (value) {
                    if (_phoneError) setState(() => _phoneError = false);
                  },
                  onTap: () {
                    if (_phoneError) setState(() => _phoneError = false);
                  },
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: Color(0xFF111827),
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Masukkan Nomor Telepon',
                    hintStyle: TextStyle(
                      fontFamily: 'Inter',
                      color: Color(0xFF9CA3AF),
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_phoneError)
          const Padding(
            padding: EdgeInsets.only(top: 4, left: 4),
            child: Text(
              'Nomor telepon harus diisi',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11,
                color: Color(0xFFEF4444),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildUploadField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            if (_imageError) setState(() => _imageError = false);
            _showImagePickerSheet();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _imageError 
                    ? Colors.red 
                    : (_pickedImage != null
                        ? const Color(0xFF7743DB).withValues(alpha: 0.4)
                        : Colors.grey.shade200),
                width: 1.5,
              ),
            ),
            padding: const EdgeInsets.only(left: 16, top: 16, bottom: 16, right: 8),
            child: _pickedImage != null
                ? Row(
                    children: [
                      // Image preview thumbnail
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: kIsWeb
                            ? Image.network(
                                _pickedImage!.path,
                                width: 48,
                                height: 48,
                                fit: BoxFit.cover,
                              )
                            : Image.file(
                                File(_pickedImage!.path),
                                width: 48,
                                height: 48,
                                fit: BoxFit.cover,
                              ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _pickedImage!.name,
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                color: Color(0xFF111827),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Ketuk untuk mengubah',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                color: Color(0xFF9CA3AF),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 48,
                        child: Center(
                          child: Icon(
                            Icons.check_circle_rounded,
                            color: const Color(0xFF7743DB),
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Icon(
                        Icons.cloud_upload_outlined,
                        color: Colors.grey.shade400,
                        size: 22,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Unggah Foto Profile',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            color: Color(0xFF9CA3AF),
                            fontSize: 14,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 48,
                        child: Center(
                          child: Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.grey.shade400,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        if (_imageError)
          const Padding(
            padding: EdgeInsets.only(top: 4, left: 4),
            child: Text(
              'Foto profile harus diisi',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11,
                color: Color(0xFFEF4444),
              ),
            ),
          ),
      ],
    );
  }
}
