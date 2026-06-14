import 'package:flutter/material.dart';
import '../../widgets/tukareen_background.dart';
import 'tukareen_edit_profile_saya_screen.dart';
import '../../../data/user_profile_data.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class TukareenProfileSayaScreen extends StatefulWidget {
  const TukareenProfileSayaScreen({super.key});

  @override
  State<TukareenProfileSayaScreen> createState() => _TukareenProfileSayaScreenState();
}

class _TukareenProfileSayaScreenState extends State<TukareenProfileSayaScreen> {
  bool _obscurePassword = true;

  ImageProvider _getAvatarImage() {
    if (UserProfileData.instance.imagePath != null) {
      if (kIsWeb) {
        return NetworkImage(UserProfileData.instance.imagePath!);
      } else {
        return FileImage(File(UserProfileData.instance.imagePath!));
      }
    }
    return const AssetImage('assets/images/user_profile.jpg');
  }

  void _pickImageSource() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      backgroundColor: Colors.white,
      isScrollControlled: true,
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 24),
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
                    _pickImage(ImageSource.camera);
                  },
                ),
                const Divider(height: 1),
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
                    _pickImage(ImageSource.gallery);
                  },
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        );
      }
    );
  }

  void _pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: source);
    if (image != null) {
      UserProfileData.instance.updateProfile(imagePath: image.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListenableBuilder(
        listenable: UserProfileData.instance,
        builder: (context, _) {
          final profile = UserProfileData.instance;
          return Stack(
            children: [
              const TukareenBackground(),
              SafeArea(
                child: Column(
                  children: [
                    _buildHeader(context),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAvatar(),
                            const SizedBox(height: 32),
                            _buildField(label: 'ID Pengguna', value: profile.id),
                            _buildField(label: 'Nama Lengkap', value: profile.name),
                            _buildField(label: 'Email', value: profile.email),
                            _buildField(
                              label: 'Password',
                              value: profile.password,
                              obscureText: _obscurePassword,
                              trailing: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                                child: Icon(
                                  _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                  size: 20,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            _buildField(
                              label: 'Nomor Telepon',
                              value: profile.phone,
                              leading: _buildIndonesianFlag(),
                            ),
                            _buildField(
                              label: 'Gender',
                              value: profile.gender,
                              trailing: const Icon(Icons.keyboard_arrow_down, size: 24, color: Colors.black),
                            ),
                            _buildField(
                              label: 'Tanggal Lahir',
                              value: profile.birthDate,
                              trailing: const Icon(Icons.calendar_today_outlined, size: 20, color: Colors.black),
                            ),
                            const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
                _buildBottomButton(context),
              ],
            ),
          ),
        ],
      );
    },
  ),
);
}

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.arrow_back,
                color: Color(0xFF111827),
                size: 28,
              ),
            ),
          ),
          const Text(
            'Profile Saya',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Center(
      child: Stack(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF7743DB).withValues(alpha: 0.2), width: 3),
              image: DecorationImage(
                image: _getAvatarImage(),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: _pickImageSource,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF7743DB),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndonesianFlag() {
    return Container(
      width: 20,
      height: 20,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(child: Container(color: Colors.red)),
          Expanded(child: Container(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildField({
    required String label,
    required String value,
    Widget? trailing,
    Widget? leading,
    bool obscureText = false,
  }) {
    final displayValue = obscureText ? '•' * value.length : value;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                ?leading,
                Expanded(
                  child: Text(
                    displayValue,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TukareenEditProfileSayaScreen(),
              ),
            );
            if (result == true) {
              setState(() {});
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7743DB),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
          child: const Text(
            'Edit Profile Saya',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
