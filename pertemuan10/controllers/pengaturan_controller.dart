import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class PengaturanController extends GetxController {
  static const String _darkModeKey = 'isDarkMode';

  final GetStorage _storage = GetStorage();
  final RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    isDarkMode.value = _storage.read<bool>(_darkModeKey) ?? false;
  }

  ThemeMode get themeMode =>
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    _storage.write(_darkModeKey, value);
    Get.changeThemeMode(themeMode);
  }
}
