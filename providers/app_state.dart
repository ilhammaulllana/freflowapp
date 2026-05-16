import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  int _currentIndex = 0;
  bool _isDarkMode = false;
  bool _isLoggedIn = false;

  int get currentIndex => _currentIndex;
  bool get isDarkMode => _isDarkMode;
  bool get isLoggedIn => _isLoggedIn;

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void login() {
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    _currentIndex = 0;
    notifyListeners();
  }
}
