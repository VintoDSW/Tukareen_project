import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../presentation/widgets/tukareen_background.dart';

class TukareenPenggunaTerdaftarNotifikasiScreen extends StatefulWidget {
  const TukareenPenggunaTerdaftarNotifikasiScreen({super.key});

  @override
  State<TukareenPenggunaTerdaftarNotifikasiScreen> createState() => _TukareenPenggunaTerdaftarNotifikasiScreenState();
}

class _TukareenPenggunaTerdaftarNotifikasiScreenState extends State<TukareenPenggunaTerdaftarNotifikasiScreen> {
  bool isSemuaSelected = true;
  bool _allMarkedAsRead = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 1. Background Gradient
          const TukareenBackground(),

          // 2. Content
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Header ---
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 16),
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
                        'Notifikasi',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                ),

                // --- Mark all as read ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _allMarkedAsRead = true;
                        });
                      },
                      child: const Text(
                        'Tandai semua dibaca',
                        style: TextStyle(
                          color: Color(0xFF7743DB),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // --- Toggle Tabs ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isSemuaSelected = true;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: isSemuaSelected ? const Color(0xFF7743DB) : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  'Semua',
                                  style: TextStyle(
                                    color: isSemuaSelected ? Colors.white : Colors.black,
                                    fontWeight: isSemuaSelected ? FontWeight.bold : FontWeight.w500,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isSemuaSelected = false;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: !isSemuaSelected ? const Color(0xFF7743DB) : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  'Belum Dibaca',
                                  style: TextStyle(
                                    color: !isSemuaSelected ? Colors.white : Colors.black,
                                    fontWeight: !isSemuaSelected ? FontWeight.bold : FontWeight.w500,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // --- Notification List ---
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Hari ini
                        if (isSemuaSelected || !_allMarkedAsRead) ...[
                          const Text(
                            'Hari ini',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Inter',
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildNotificationCard(
                            iconPath: 'assets/icons/gift.svg',
                            title: 'Klaim Bonus Harianmu!',
                            description: 'Ambil bonus koin harian Anda sekarang sebelum hangus. Klik untuk klaim!',
                            time: 'Baru',
                            isUnread: !_allMarkedAsRead,
                            iconHasDot: !_allMarkedAsRead,
                          ),
                          const SizedBox(height: 12),
                          _buildNotificationCard(
                            iconWidget: Icon(
                              Icons.confirmation_num_rounded,
                              color: !_allMarkedAsRead ? const Color(0xFF7743DB) : Colors.grey,
                              size: 24,
                            ),
                            title: 'Ingat Tukar Kuponmu!',
                            description: 'Kamu punya 3 kupon yang belum digunakan. Jangan sampai hangus ya!',
                            time: '5j',
                            isUnread: !_allMarkedAsRead,
                            iconHasDot: !_allMarkedAsRead,
                          ),
                          const SizedBox(height: 24),
                        ],
                        
                        // Empty state for "Belum Dibaca" when all are read
                        if (!isSemuaSelected && _allMarkedAsRead)
                          const Padding(
                            padding: EdgeInsets.only(top: 60.0),
                            child: Center(
                              child: Text(
                                'Semua notifikasi sudah dibaca',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ),
                          ),

                        if (isSemuaSelected) ...[
                          // Kemarin
                          const Text(
                            'Kemarin',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Inter',
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildNotificationCard(
                            iconWidget: const Icon(
                              Icons.check_circle,
                              color: Colors.grey,
                              size: 24,
                            ),
                            title: 'Pembelian Kupon Berhasil',
                            description: 'Kupon E-Book Teknologi Multimedia Qoorva berhasil dibeli. Jangan lupa untuk ditukareen. Selamat Belajar!',
                            time: '22:00',
                            isUnread: false,
                            iconHasDot: false,
                          ),
                          const SizedBox(height: 12),
                          _buildNotificationCard(
                            iconWidget: const Icon(
                              Icons.confirmation_num_rounded,
                              color: Colors.grey,
                              size: 24,
                            ),
                            title: 'Kupon Baru Tersedia',
                            description: 'Kupon E-Book Teknologi Multimedia Qoorva Diskon 55% baru saja ditambahkan ke akunmu. Yuk dibeli!',
                            time: '07:00',
                            isUnread: false,
                            iconHasDot: false,
                          ),
                          const SizedBox(height: 40),
                        ],
                      ],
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

  Widget _buildNotificationCard({
    String? iconPath,
    Widget? iconWidget,
    required String title,
    required String description,
    required String time,
    required bool isUnread,
    required bool iconHasDot,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: isUnread ? const Color(0xFFF3EDF7) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isUnread ? Border.all(color: const Color(0xFFDCD2EC), width: 1.0) : null,
        boxShadow: isUnread
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(11),
        child: Container(
          decoration: BoxDecoration(
            border: isUnread
                ? const Border(
                    left: BorderSide(
                      color: Color(0xFF7743DB),
                      width: 4.0,
                    ),
                  )
                : null,
          ),
          padding: const EdgeInsets.all(16.0),
          child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Container
          Stack(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isUnread ? const Color(0xFFE2D4F0) : const Color(0xFFE5E7EB),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: iconWidget ??
                      (iconPath != null
                          ? SvgPicture.asset(
                              iconPath,
                              width: 24,
                              height: 24,
                              colorFilter: isUnread
                                  ? const ColorFilter.mode(
                                      Color(0xFF7743DB),
                                      BlendMode.srcIn,
                                    )
                                  : const ColorFilter.mode(
                                      Colors.grey,
                                      BlendMode.srcIn,
                                    ),
                            )
                          : const Icon(Icons.notifications, color: Color(0xFF7743DB))),
                ),
              ),
              if (iconHasDot)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: const Color(0xFF7743DB),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: isUnread ? const Color(0xFF111827) : const Color(0xFF6B7280),
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 12,
                        color: isUnread ? const Color(0xFF6B7280) : const Color(0xFF9CA3AF),
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: isUnread ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF),
                    fontFamily: 'Inter',
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
        ),
      ),
    );
  }
}
