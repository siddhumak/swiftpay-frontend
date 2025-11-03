import 'package:get/get.dart';

class MerchantDashboardController extends GetxController {
  final totalTransactions = 0.obs;
  final totalRevenue = 0.0.obs;
  final pendingMandates = 0.obs;
  final kycStatus = 'PENDING'.obs;

  @override
  void onInit() {
    super.onInit();
    loadSummary();
  }

  Future<void> loadSummary() async {
    await Future.delayed(const Duration(milliseconds: 300));
    totalTransactions.value = 4123;
    totalRevenue.value = 12000000; // paise or inr minor; display format later
    pendingMandates.value = 17;
    kycStatus.value = 'VERIFIED';
  }
}

