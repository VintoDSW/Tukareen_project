import 'package:flutter/material.dart';
import '../../widgets/tukareen_background.dart';
import '../../../data/user_profile_data.dart';
import 'package:image_picker/image_picker.dart';

class TukareenEditProfileSayaScreen extends StatefulWidget {
  const TukareenEditProfileSayaScreen({super.key});

  @override
  State<TukareenEditProfileSayaScreen> createState() => _TukareenEditProfileSayaScreenState();
}

class _TukareenEditProfileSayaScreenState extends State<TukareenEditProfileSayaScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  
  late String _selectedGender;
  late DateTime _selectedDate;
  String? _imagePath;
  String _imageName = 'AtongProfile.png';
  bool _obscurePassword = true;
  
  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: UserProfileData.instance.name);
    _phoneController = TextEditingController(text: UserProfileData.instance.phone);
    _passwordController = TextEditingController(text: UserProfileData.instance.password);
    _selectedGender = UserProfileData.instance.gender;
    
    try {
      final parts = UserProfileData.instance.birthDate.split('/');
      if (parts.length == 3) {
        _selectedDate = DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
      } else {
        _selectedDate = DateTime(1900, 3, 8);
      }
    } catch (_) {
      _selectedDate = DateTime(1900, 3, 8);
    }

    _imagePath = UserProfileData.instance.imagePath;
    if (_imagePath != null) {
      _imageName = _imagePath!.split('/').last;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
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
      setState(() {
        _imagePath = image.path;
        _imageName = image.name;
      });
    }
  }

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      UserProfileData.instance.updateProfile(
        name: _nameController.text,
        phone: _phoneController.text,
        password: _passwordController.text,
        gender: _selectedGender,
        birthDate: _formattedDate,
        imagePath: _imagePath,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data berhasil disimpan!')),
      );
      Navigator.pop(context, true);
    }
  }

  String get _formattedDate {
    return "${_selectedDate.day.toString().padLeft(2, '0')}/${_selectedDate.month.toString().padLeft(2, '0')}/${_selectedDate.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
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
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildField(
                            label: 'ID Pengguna',
                            initialValue: UserProfileData.instance.id,
                            readOnly: true,
                          ),
                          _buildField(
                            label: 'Nama Lengkap',
                            controller: _nameController,
                          ),
                          _buildField(
                            label: 'Email',
                            initialValue: UserProfileData.instance.email,
                            readOnly: true,
                          ),
                          
                          // Gender Dropdown
                          Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Gender',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF6B7280),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                DropdownButtonFormField<String>(
                                  initialValue: _selectedGender,
                                  icon: const Icon(Icons.keyboard_arrow_down, size: 24, color: Colors.black),
                                  decoration: _inputDecoration(),
                                  items: ['Pria', 'Wanita'].map((String value) {
                                    return DropdownMenuItem<String>(
                                      value: value,
                                      child: Text(
                                        value,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFF111827),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (newValue) {
                                    if (newValue != null) {
                                      setState(() {
                                        _selectedGender = newValue;
                                      });
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                          
                          // Tanggal Lahir
                          _buildField(
                            label: 'Tanggal Lahir',
                            controller: TextEditingController(text: _formattedDate),
                            readOnly: true,
                            onTap: _pickDate,
                            trailing: const Icon(Icons.calendar_today_outlined, size: 20, color: Color(0xFF9CA3AF)),
                          ),
                          
                          // Nomor Telepon
                          _buildField(
                            label: 'Nomor Telepon',
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            leading: _buildPhonePrefix(),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Nomor telepon tidak boleh kosong';
                              }
                              if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                                return 'Hanya boleh berisi angka';
                              }
                              if (value.length < 9 || value.length > 15) {
                                return 'Nomor telepon tidak valid';
                              }
                              return null;
                            },
                          ),
                          
                          // Ubah Kata Sandi
                          _buildField(
                            label: 'Ubah Kata Sandi',
                            controller: _passwordController,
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
                                color: const Color(0xFF9CA3AF),
                              ),
                            ),
                            validator: (value) {
                              if (value != null && value.isNotEmpty && value.length < 6) {
                                return 'Kata sandi minimal 6 karakter';
                              }
                              return null;
                            },
                          ),
                          
                          // Unggah Gambar
                          _buildField(
                            label: 'Unggah Gambar',
                            controller: TextEditingController(text: _imageName),
                            readOnly: true,
                            onTap: _pickImageSource,
                            leading: const Padding(
                              padding: EdgeInsets.only(right: 12),
                              child: Icon(Icons.attach_file, size: 20, color: Color(0xFF9CA3AF)),
                            ),
                          ),
                          
                          const SizedBox(height: 16),
                          _buildBottomButton(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 32, bottom: 20, left: 16, right: 16),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.arrow_back,
                color: Color(0xFF111827),
                size: 28,
              ),
            ),
          ),
          Column(
            children: const [
              Text(
                'Edit Profile Saya',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Silahkan isi kembali data yang ingin diubah!',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF4B5563),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPhonePrefix() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20,
          height: 20,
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
        ),
        const SizedBox(width: 4),
        const Icon(Icons.keyboard_arrow_down, size: 20, color: Color(0xFF9CA3AF)),
        const SizedBox(width: 12),
        Container(
          width: 1,
          height: 20,
          color: const Color(0xFFE5E7EB),
        ),
        const SizedBox(width: 12),
      ],
    );
  }

  InputDecoration _inputDecoration({Widget? prefixIcon, Widget? suffixIcon}) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFF3F4F6), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFF3F4F6), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF7743DB), width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      prefixIcon: prefixIcon,
      prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
      suffixIcon: suffixIcon,
      suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
    );
  }

  Widget _buildField({
    required String label,
    String? initialValue,
    TextEditingController? controller,
    bool readOnly = false,
    bool obscureText = false,
    Widget? trailing,
    Widget? leading,
    VoidCallback? onTap,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF6B7280),
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            initialValue: initialValue,
            controller: controller,
            readOnly: readOnly,
            obscureText: obscureText,
            onTap: onTap,
            keyboardType: keyboardType,
            validator: validator,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Color(0xFF111827),
            ),
            decoration: _inputDecoration(
              prefixIcon: leading != null
                  ? Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: leading,
                    )
                  : null,
              suffixIcon: trailing != null
                  ? Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: trailing,
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _saveData,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF7743DB),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: const Text(
          'Simpan Data',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
