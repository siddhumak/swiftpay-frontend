import 'package:get/get.dart';

import '../controllers/admin_dashboard_controller.dart';
import '../controllers/merchant_dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MerchantDashboardController>(() => MerchantDashboardController());
    Get.lazyPut<AdminDashboardController>(() => AdminDashboardController());
  }
}

