import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/bank_controller.dart';

class BankVerificationScreen extends GetView<BankController> {
  const BankVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(BankController());
    final accController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Bank Verification')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(controller: accController, decoration: const InputDecoration(labelText: 'Account Number')),
                const SizedBox(height: 12),
                ElevatedButton(onPressed: () => ctrl.verify(accController.text), child: const Text('Verify')),
                const SizedBox(height: 16),
                Text('Verified: ${ctrl.verified.value}')
              ],
            )),
      ),
    );
  }
}

