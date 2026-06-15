import 'package:flutter/foundation.dart';

class UserProfileData extends ChangeNotifier {
  static final UserProfileData instance = UserProfileData._internal();
  UserProfileData._internal();

  String id = 'AT12345';
  String name = 'Atong';
  String email = 'Goresdigital@gmail.com';
  String gender = 'Pria';
  String birthDate = '08/03/1900';
  String phone = '0812345678910';
  String password = '********';
  String? imagePath;
  int points = 100; // Saldo awal points

  void updateProfile({
    String? name,
    String? email,
    String? phone,
    String? password,
    String? gender,
    String? birthDate,
    String? imagePath,
  }) {
    if (name != null) this.name = name;
    if (email != null) this.email = email;
    if (phone != null) this.phone = phone;
    if (password != null) this.password = password;
    if (gender != null) this.gender = gender;
    if (birthDate != null) this.birthDate = birthDate;
    if (imagePath != null) this.imagePath = imagePath;
    notifyListeners();
  }

  bool deductPoints(int amount) {
    if (points >= amount) {
      points -= amount;
      notifyListeners();
      return true;
    }
    return false;
  }

  void addPoints(int amount) {
    points += amount;
    notifyListeners();
  }
}
