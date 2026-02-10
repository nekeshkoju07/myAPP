import 'package:flutter/material.dart';

class SignUpProvider extends ChangeNotifier {
  // Existing password variables
  bool passwordsMatch = true;
  String? identicalPasswordMessage;

  // NEW: Name variables
  bool isNameValid = true;
  String? nameErrorMessage;

  // Name Validation Logic (Text only)
  void validateName(String name) {
    // This Regex allows only letters and spaces
    final nameRegex = RegExp(r"^[a-zA-Z\s]+$");

    if (name.isEmpty) {
      isNameValid = false;
      nameErrorMessage = "Name cannot be empty";
    } else if (!nameRegex.hasMatch(name)) {
      isNameValid = false;
      nameErrorMessage = "Only text allowed (no numbers/symbols)";
    } else if (name.length < 3) {
      isNameValid = false;
      nameErrorMessage = "Name is too short";
    } else {
      isNameValid = true;
      nameErrorMessage = null;
    }
    notifyListeners();
  }

  // Your existing password method
  void validatePassword(String pw, String cpw) {
    if (pw == cpw) {
      passwordsMatch = true;
      identicalPasswordMessage = null;
    } else {
      passwordsMatch = false;
      identicalPasswordMessage = "Please enter same password";
    }
    notifyListeners();
  }
}
