import 'package:get/get.dart';

import '../controllers/create_mandate_controller.dart';
import '../controllers/mandates_controller.dart';

class MandatesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MandatesController>(() => MandatesController());
    Get.lazyPut<CreateMandateController>(() => CreateMandateController());
  }
}

