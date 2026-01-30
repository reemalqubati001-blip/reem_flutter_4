import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class SettingsController extends GetxController {
  final Box settingsBox = Hive.box('settings');

  /// Theme
  final Rx<ThemeMode> themeMode = ThemeMode.light.obs;

  /// Language
  final RxString language = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  void _loadSettings() {
    final isDark = settingsBox.get('darkMode', defaultValue: false);
    final lang = settingsBox.get('language', defaultValue: 'en');

    themeMode.value = isDark ? ThemeMode.dark : ThemeMode.light;
    language.value = lang;

    Get.changeThemeMode(themeMode.value);
    Get.updateLocale(Locale(language.value));
  }

  void toggleTheme(bool isDark) {
    settingsBox.put('darkMode', isDark);
    themeMode.value = isDark ? ThemeMode.dark : ThemeMode.light;
    Get.changeThemeMode(themeMode.value);
  }

  void changeLanguage(String lang) {
    settingsBox.put('language', lang);
    language.value = lang;
    Get.updateLocale(Locale(lang));
  }
}
