import 'package:get/get.dart';

import '../data/item.dart';

class ListItemController extends GetxController {
  final RxList<Item> items = <Item>[
    const Item(
      name: 'Laptop',
      description: 'Perangkat komputasi portabel untuk bekerja dan belajar.',
    ),
    const Item(
      name: 'Smartphone',
      description: 'Ponsel pintar dengan layar sentuh dan koneksi internet.',
    ),
    const Item(
      name: 'Tablet',
      description: 'Layar sentuh berukuran sedang, cocok untuk membaca dan menggambar.',
    ),
    const Item(
      name: 'Smartwatch',
      description: 'Jam tangan pintar untuk memantau aktivitas dan notifikasi.',
    ),
    const Item(
      name: 'Headphone',
      description: 'Perangkat audio untuk mendengarkan musik tanpa mengganggu sekitar.',
    ),
  ].obs;

  void selectItem(Item item) {
    Get.snackbar(
      'Dipilih',
      item.name,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }
}
