import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/customers_controller.dart';

class CustomerListScreen extends GetView<CustomersController> {
  const CustomerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CustomersController());
    return Scaffold(
      appBar: AppBar(title: const Text('Customers')),
      body: Obx(() => ListView.builder(
            itemCount: controller.customers.length,
            itemBuilder: (_, i) {
              final c = controller.customers[i];
              return ListTile(
                title: Text(c['name']),
                subtitle: Text('KYC: ${c['kyc']}'),
                trailing: TextButton(
                  onPressed: () => Get.toNamed('/customers/${c['id']}'),
                  child: const Text('View'),
                ),
              );
            },
          )),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Get.toNamed('/customers/onboarding'),
        label: const Text('Onboard'),
        icon: const Icon(Icons.person_add),
      ),
    );
  }
}

