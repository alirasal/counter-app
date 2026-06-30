import 'package:flutter/material.dart';

class Themecontroller extends ChangeNotifier {
  bool _dark = false;
  bool get dark => _dark;
  ThemeMode get info => _dark ? ThemeMode.dark : ThemeMode.light;
  void changetheme() {
    _dark = !dark;
    notifyListeners();
  }
}
