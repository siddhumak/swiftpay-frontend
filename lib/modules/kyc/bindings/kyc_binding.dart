import 'package:get/get.dart';

import '../controllers/aadhaar_controller.dart';
import '../controllers/bank_controller.dart';
import '../controllers/gst_controller.dart';
import '../controllers/pan_controller.dart';

class KycBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AadhaarController>(() => AadhaarController());
    Get.lazyPut<PanController>(() => PanController());
    Get.lazyPut<GstController>(() => GstController());
    Get.lazyPut<BankController>(() => BankController());
  }
}

