import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

final themeNotifier = ValueNotifier<ThemeMode>(ThemeMode.light);

Future<void> toggleTheme() async {
  final box = Hive.box('settings');

  final isDark =
      themeNotifier.value == ThemeMode.dark;

  themeNotifier.value =
      isDark ? ThemeMode.light : ThemeMode.dark;

  await box.put(
    'darkMode',
    themeNotifier.value == ThemeMode.dark,
  );
}