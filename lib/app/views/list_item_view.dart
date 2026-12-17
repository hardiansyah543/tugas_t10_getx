import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/list_item_controller.dart';
import '../routes/app_routes.dart';

class ListItemView extends GetView<ListItemController> {
  const ListItemView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('List Item')),
      body: Obx(
        () => ListView.separated(
          itemCount: controller.items.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final item = controller.items[index];
            return ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text(item.name),
              subtitle: Text(
                item.description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Kirim data item ke halaman Detail lewat arguments.
                Get.toNamed(
                  AppRoutes.detail,
                  arguments: {
                    'name': item.name,
                    'description': item.description,
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
