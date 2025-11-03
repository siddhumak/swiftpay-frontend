import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/transactions_controller.dart';

class TransactionsListScreen extends GetView<TransactionsController> {
  const TransactionsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TransactionsController());
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.transactions.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (_, i) {
            final t = controller.transactions[i];
            return ListTile(
              title: Text('${t['id']} • ₹${t['amount']}'),
              subtitle: Text('${t['status']} • ${t['createdAt']}'),
              onTap: () => Get.toNamed('/transactions/${t['id']}'),
            );
          },
        );
      }),
    );
  }
}

