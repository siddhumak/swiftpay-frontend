import 'package:get/get.dart';

class AdminDashboardController extends GetxController {
  final totalMerchants = 0.obs;
  final totalTransactions = 0.obs;
  final compliancePending = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadSummary();
  }

  Future<void> loadSummary() async {
    await Future.delayed(const Duration(milliseconds: 300));
    totalMerchants.value = 128;
    totalTransactions.value = 102934;
    compliancePending.value = 9;
  }
}

