import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/transaction_detail_controller.dart';

class TransactionDetailsScreen extends GetView<TransactionDetailController> {
  const TransactionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final id = Get.parameters['id'] ?? 'unknown';
    final ctrl = Get.put(TransactionDetailController());
    ctrl.load(id);
    return Scaffold(
      appBar: AppBar(title: Text('Transaction $id')),
      body: Obx(() {
        final d = ctrl.detail.value;
        if (d == null) return const Center(child: CircularProgressIndicator());
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Amount: ₹${d['amount']}'),
              const SizedBox(height: 8),
              Text('Status: ${d['status']}'),
              const SizedBox(height: 8),
              Text('Method: ${d['method']}'),
              const SizedBox(height: 8),
              Text('Created: ${d['createdAt']}'),
            ],
          ),
        );
      }),
    );
  }
}

