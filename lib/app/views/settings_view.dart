import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: Obx(
        () => SwitchListTile(
          title: const Text('Mode Gelap'),
          subtitle: const Text('Nilai ini tetap tersimpan meski aplikasi ditutup.'),
          value: controller.isDarkMode.value,
          onChanged: controller.toggleDarkMode,
        ),
      ),
    );
  }
}
