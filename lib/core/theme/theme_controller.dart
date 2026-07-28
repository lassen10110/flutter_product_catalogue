import 'package:flutter/material.dart';

import 'theme_storage.dart';

class ThemeController extends ChangeNotifier {
  ThemeController({required this.storage});

  final ThemeStorage storage;

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  Future<void> initialize() async {
    try {
      _themeMode = await storage.readThemeMode();
      notifyListeners();
    } on Exception {
      // Keep the system theme when local preferences are unavailable.
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;

    _themeMode = mode;
    notifyListeners();

    try {
      await storage.writeThemeMode(mode);
    } on Exception {
      // The selected theme remains active for the current session.
    }
  }
}
