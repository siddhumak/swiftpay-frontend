import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/mandates_controller.dart';

class MandatesListScreen extends GetView<MandatesController> {
  const MandatesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MandatesController());
    return Scaffold(
      appBar: AppBar(title: const Text('Mandates')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed('/mandates/create'),
        label: const Text('Create'),
        icon: const Icon(Icons.add),
      ),
      body: Obx(() => ListView.builder(
            itemCount: controller.mandates.length,
            itemBuilder: (_, i) {
              final m = controller.mandates[i];
              return ListTile(
                title: Text(m['id']),
                subtitle: Text('Status: ${m['status']}'),
              );
            },
          )),
    );
  }
}

