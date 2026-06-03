import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ThemeProvider extends ChangeNotifier {
  // final Box settingsBox = Hive.box('settings');

  // ThemeMode _themeMode = ThemeMode.light;

  // ThemeMode get themeMode => _themeMode;

  // bool get isDarkMode => _themeMode == ThemeMode.dark;

  // ThemeProvider() {
  //   loadTheme();
  // }

  // void loadTheme() {
  //   final isDark = settingsBox.get(
  //     'darkMode',
  //     defaultValue: false,
  //   );

  //   _themeMode =
  //       isDark ? ThemeMode.dark : ThemeMode.light;

  //   notifyListeners();
  // }

  // Future<void> toggleTheme() async {
  //   _themeMode =
  //       _themeMode == ThemeMode.dark
  //           ? ThemeMode.light
  //           : ThemeMode.dark;

  //   await settingsBox.put(
  //     'darkMode',
  //     _themeMode == ThemeMode.dark,
  //   );

  //   notifyListeners();
  // }

  // Future<void> setTheme(bool isDark) async {
  //   _themeMode =
  //       isDark ? ThemeMode.dark : ThemeMode.light;

  //   await settingsBox.put(
  //     'darkMode',
  //     isDark,
  //   );

  //   notifyListeners();
  // }
}