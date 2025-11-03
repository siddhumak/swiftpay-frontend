import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/compliance_controller.dart';

class ComplianceScreen extends GetView<ComplianceController> {
  const ComplianceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(ComplianceController());
    return Scaffold(
      appBar: AppBar(title: const Text('Compliance')),
      body: Obx(() => Center(child: Text('Pending issues: ${ctrl.pendingIssues}'))),
    );
  }
}

