import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/merchant_dashboard_controller.dart';

class MerchantDashboard extends GetView<MerchantDashboardController> {
  const MerchantDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MerchantDashboardController());
    return Scaffold(
      appBar: AppBar(title: const Text('Merchant Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total Transactions: ${controller.totalTransactions}'),
                const SizedBox(height: 8),
                Text('Total Revenue: ₹${controller.totalRevenue.value.toStringAsFixed(2)}'),
                const SizedBox(height: 8),
                Text('Pending Mandates: ${controller.pendingMandates}'),
                const SizedBox(height: 8),
                Text('KYC Status: ${controller.kycStatus.value}'),
              ],
            )),
      ),
    );
  }
}

