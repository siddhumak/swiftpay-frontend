import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/reconciliation_controller.dart';

class ReconciliationScreen extends GetView<ReconciliationController> {
  const ReconciliationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(ReconciliationController());
    return Scaffold(
      appBar: AppBar(title: const Text('Reconciliation')),
      body: Obx(() => Center(child: Text('Mismatches: ${ctrl.mismatches}'))),
    );
  }
}

