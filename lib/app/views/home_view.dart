import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.home_rounded, size: 80),
            const SizedBox(height: 16),
            const Text(
              'Selamat datang!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: 220,
              child: ElevatedButton.icon(
                onPressed: () => Get.toNamed(AppRoutes.list),
                icon: const Icon(Icons.list),
                label: const Text('List Item'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: 220,
              child: OutlinedButton.icon(
                onPressed: () => Get.toNamed(AppRoutes.settings),
                icon: const Icon(Icons.settings),
                label: const Text('Pengaturan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
