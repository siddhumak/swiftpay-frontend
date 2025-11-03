import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/aadhaar_controller.dart';

class AadhaarVerificationScreen extends GetView<AadhaarController> {
  const AadhaarVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AadhaarController());
    final otpController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Aadhaar Verification')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElevatedButton(onPressed: ctrl.initiate, child: const Text('Send OTP')),
                const SizedBox(height: 12),
                if (ctrl.otpSent.value) ...[
                  TextField(controller: otpController, decoration: const InputDecoration(labelText: 'Enter OTP')),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: () => ctrl.verifyOtp(otpController.text), child: const Text('Verify OTP')),
                ],
                const SizedBox(height: 16),
                Text('Verified: ${ctrl.verified.value}')
              ],
            )),
      ),
    );
  }
}

