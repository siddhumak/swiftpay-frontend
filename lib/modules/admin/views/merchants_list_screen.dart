import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/merchants_list_controller.dart';

class MerchantsListScreen extends GetView<MerchantsListController> {
  const MerchantsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(MerchantsListController());
    return Scaffold(
      appBar: AppBar(title: const Text('All Merchants')),
      body: Obx(() => ListView.builder(
            itemCount: ctrl.merchants.length,
            itemBuilder: (_, i) {
              final m = ctrl.merchants[i];
              return ListTile(
                title: Text(m['name']),
                subtitle: Text('Status: ${m['status']}'),
                onTap: () => Get.toNamed('/admin/merchant/${m['id']}'),
              );
            },
          )),
    );
  }
}

