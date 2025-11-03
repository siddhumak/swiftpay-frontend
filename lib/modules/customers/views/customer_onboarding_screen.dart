import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/onboarding_controller.dart';

class CustomerOnboardingScreen extends GetView<OnboardingController> {
  const CustomerOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(OnboardingController());
    return Scaffold(
      appBar: AppBar(title: const Text('Customer Onboarding')),
      body: Obx(() => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Step: ${ctrl.step.value + 1}/5'),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  children: const [
                    Chip(label: Text('Aadhaar')),
                    Chip(label: Text('PAN')),
                    Chip(label: Text('GST')),
                    Chip(label: Text('Bank')),
                    Chip(label: Text('Confirm')),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    OutlinedButton(onPressed: ctrl.step.value == 0 ? null : ctrl.prev, child: const Text('Back')),
                    const SizedBox(width: 12),
                    ElevatedButton(onPressed: ctrl.next, child: const Text('Next')),
                  ],
                )
              ],
            ),
          )),
    );
  }
}

