import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/pan_controller.dart';

class PanVerificationScreen extends GetView<PanController> {
  const PanVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(PanController());
    final panController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('PAN Verification')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(controller: panController, decoration: const InputDecoration(labelText: 'PAN')),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: () => ctrl.verify(panController.text), child: const Text('Verify')),
                const SizedBox(height: 16),
                Text('Verified: ${ctrl.verified.value}')
              ],
            )),
      ),
    );
  }
}

