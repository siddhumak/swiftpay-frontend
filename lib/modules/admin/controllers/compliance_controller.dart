import 'package:get/get.dart';

class ComplianceController extends GetxController {
  final pendingIssues = 0.obs;
  @override
  void onInit() {
    super.onInit();
    pendingIssues.value = 5;
  }
}

