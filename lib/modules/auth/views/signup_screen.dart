import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/colors.dart';

import '../controllers/signup_controller.dart';

class SignupScreen extends GetView<SignupController> {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(SignupController());
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary.withAlpha(18),
              AppColors.background,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              color: AppColors.surface,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.account_balance_wallet_outlined, color: AppColors.primary),
                          const SizedBox(width: 8),
                          Text('Create your TrishPay account', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      TextField(
                        controller: ctrl.nameController,
                        decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline)),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: ctrl.emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.alternate_email)),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: ctrl.phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_outlined)),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: ctrl.pinController,
                        obscureText: true,
                        decoration: const InputDecoration(labelText: 'Create PIN', prefixIcon: Icon(Icons.lock_outline)),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: ctrl.confirmPinController,
                        obscureText: true,
                        decoration: const InputDecoration(labelText: 'Confirm PIN', prefixIcon: Icon(Icons.lock_outline)),
                      ),
                      const SizedBox(height: 8),
                      Obx(() => ctrl.error.value == null
                          ? const SizedBox.shrink()
                          : Text(ctrl.error.value!, style: const TextStyle(color: AppColors.error))),
                      const SizedBox(height: 16),
                      Obx(() => ElevatedButton(
                            onPressed: ctrl.isLoading.value ? null : ctrl.submitSignup,
                            style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                            child: ctrl.isLoading.value
                                ? const SizedBox(height: 22, width: 22, child: CircularProgressIndicator(strokeWidth: 2))
                                : const Text('Create account'),
                          )),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Already have an account?', style: TextStyle(color: AppColors.subtext)),
                          TextButton(onPressed: () => Get.back(), child: Text('Log in', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600))),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

