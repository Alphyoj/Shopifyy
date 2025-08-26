import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../../services/local_storage.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.system;
  ThemeMode get mode => _mode;

  ThemeProvider() {
    final box = Hive.box(LocalStorage.settingsBox);
    final saved = box.get('themeMode') as String?;
    if (saved == 'light') _mode = ThemeMode.light;
    if (saved == 'dark') _mode = ThemeMode.dark;
  }

  void toggle() {
    _mode = _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    Hive.box(LocalStorage.settingsBox).put('themeMode', _mode.name);
    notifyListeners();
  }
}
