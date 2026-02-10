import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;

  Future<User?> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final _cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return _cred.user;
    } catch (e) {
      log("Something went wrong!!!");
    }
    return null;
  }

  Future<User?> loginUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final _cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return _cred.user;
    } catch (e) {
      log("Something went wrong!!!");
    }
    return null;
  }

  Future<void> signout() async {
    try {
      await _auth.signOut();
    } catch (e) {
      log("Something went wrong!!!");
    }
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }
}
