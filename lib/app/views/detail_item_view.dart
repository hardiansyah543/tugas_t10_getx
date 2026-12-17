import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailItemView extends StatelessWidget {
  const DetailItemView({super.key});

  @override
  Widget build(BuildContext context) {
    // Membaca data yang dikirim dari halaman List Item.
    final args = (Get.arguments as Map<String, dynamic>?) ?? {};
    final name = args['name'] as String? ?? '-';
    final description = args['description'] as String? ?? '-';

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Item')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}
