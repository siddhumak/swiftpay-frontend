import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../config/app_routes.dart';
import '../../../core/services/storage_service.dart';

class LoginController extends GetxController {
  final phoneController = TextEditingController();
  final pinController = TextEditingController();
  final isLoading = false.obs;
  final error = RxnString();

  void submitLogin({required bool asAdmin}) async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 600));
    isLoading.value = false;
    // Mock success
    Get.find<StorageService>().setToken('mock-token');
    Get.find<StorageService>().setRole(asAdmin ? 'ADMIN' : 'MERCHANT');
    if (asAdmin) {
      Get.offAllNamed(AppRoutes.adminDashboard);
    } else {
      Get.offAllNamed(AppRoutes.dashboard);
    }
  }
}

