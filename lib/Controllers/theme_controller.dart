import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  final _box = GetStorage();
  static const _key = 'isDarkMode';


  final RxBool isDarkMode = false.obs;

  /// public getter used by main.dart
  ThemeMode get currentThemeMode =>
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _loadFromBox();
    // apply the stored theme immediately
    Get.changeThemeMode(currentThemeMode);
  }

  bool _loadFromBox() => _box.read(_key) ?? false;

  void _saveToBox(bool value) => _box.write(_key, value);

  /// toggle called from UI
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(currentThemeMode);
    _saveToBox(isDarkMode.value);
  }

  /// optional: set explicitly
  void setTheme(ThemeMode mode) {
    isDarkMode.value = mode == ThemeMode.dark;
    Get.changeThemeMode(mode);
    _saveToBox(isDarkMode.value);
  }
}
