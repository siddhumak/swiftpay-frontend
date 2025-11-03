import 'package:get/get.dart';

import '../controllers/customer_detail_controller.dart';
import '../controllers/customers_controller.dart';
import '../controllers/onboarding_controller.dart';

class CustomersBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomersController>(() => CustomersController());
    Get.lazyPut<CustomerDetailController>(() => CustomerDetailController());
    Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}

