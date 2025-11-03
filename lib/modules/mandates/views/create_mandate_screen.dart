import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/create_mandate_controller.dart';

class CreateMandateScreen extends GetView<CreateMandateController> {
  const CreateMandateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(CreateMandateController());
    return Scaffold(
      appBar: AppBar(title: const Text('Create Mandate')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Status: ${ctrl.status.value}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: ctrl.isSubmitting.value ? null : ctrl.submit,
                  child: ctrl.isSubmitting.value
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('Submit'),
                ),
              ],
            )),
      ),
    );
  }
}

