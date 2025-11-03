import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../config/app_routes.dart';
import '../../../core/services/storage_service.dart';

class SignupController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final pinController = TextEditingController();
  final confirmPinController = TextEditingController();
  final isLoading = false.obs;
  final error = RxnString();

  void submitSignup() async {
    if (pinController.text != confirmPinController.text) {
      error.value = 'PIN and Confirm PIN do not match';
      return;
    }
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 700));
    isLoading.value = false;
    Get.find<StorageService>().setToken('mock-token');
    Get.find<StorageService>().setRole('MERCHANT');
    Get.offAllNamed(AppRoutes.dashboard);
  }
}

