import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  static const _darkModeKey = 'dark_mode';

  final _box = GetStorage();
  final RxBool isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Membaca nilai yang tersimpan sebelumnya (default: false).
    isDarkMode.value = _box.read<bool>(_darkModeKey) ?? false;
  }

  void toggleDarkMode(bool value) {
    isDarkMode.value = value;
    _box.write(_darkModeKey, value);
  }
}
