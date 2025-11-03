import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/admin_dashboard_controller.dart';

class AdminDashboard extends GetView<AdminDashboardController> {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AdminDashboardController());
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total Merchants: ${controller.totalMerchants}'),
                const SizedBox(height: 8),
                Text('Total Transactions: ${controller.totalTransactions}'),
                const SizedBox(height: 8),
                Text('Compliance Pending: ${controller.compliancePending}'),
              ],
            )),
      ),
    );
  }
}

