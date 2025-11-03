import 'package:get/get.dart';

import '../../../config/app_routes.dart';
import '../../../core/services/storage_service.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final storage = Get.find<StorageService>();
    final token = storage.getToken();
    final role = storage.getRole();
    if (token != null && token.isNotEmpty) {
      if (role == 'ADMIN') {
        Get.offAllNamed(AppRoutes.adminDashboard);
      } else {
        Get.offAllNamed(AppRoutes.dashboard);
      }
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}

