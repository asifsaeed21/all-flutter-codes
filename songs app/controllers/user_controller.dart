import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserController extends ChangeNotifier {
  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;

  void signupUser({
    required String name,
    required String age,
    required String email,
    required String password,
  }) {
    _currentUser = UserModel(
      name: name,
      age: age,
      email: email,
      password: password,
    );
    notifyListeners();
  }

  bool loginUser({required String email, required String password}) {
    if (_currentUser != null &&
        _currentUser!.email == email &&
        _currentUser!.password == password) {
      return true;
    }
    return false;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}