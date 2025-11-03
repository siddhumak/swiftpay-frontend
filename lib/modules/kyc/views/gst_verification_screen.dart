import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/gst_controller.dart';

class GstVerificationScreen extends GetView<GstController> {
  const GstVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(GstController());
    final gstController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('GST Verification')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(controller: gstController, decoration: const InputDecoration(labelText: 'GSTIN')),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: () => ctrl.verify(gstController.text), child: const Text('Verify')),
                const SizedBox(height: 16),
                Text('Verified: ${ctrl.verified.value}')
              ],
            )),
      ),
    );
  }
}

