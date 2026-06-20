import 'package:flutter/material.dart';

class ThemeService
    extends ChangeNotifier {

  bool dark =
      false;

  bool get isDark =>
      dark;

  void change() {

    dark =
        !dark;

    notifyListeners();
  }
}