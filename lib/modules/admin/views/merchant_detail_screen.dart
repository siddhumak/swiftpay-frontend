import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/merchant_detail_controller.dart';

class MerchantDetailScreen extends GetView<MerchantDetailController> {
  const MerchantDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final id = Get.parameters['id'] ?? 'unknown';
    final ctrl = Get.put(MerchantDetailController());
    ctrl.load(id);
    return Scaffold(
      appBar: AppBar(title: Text('Merchant $id')),
      body: Obx(() {
        final d = ctrl.detail.value;
        if (d == null) return const Center(child: CircularProgressIndicator());
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Name: ${d['name']}'),
              const SizedBox(height: 8),
              Text('KYC: ${d['kyc']}'),
            ],
          ),
        );
      }),
    );
  }
}

