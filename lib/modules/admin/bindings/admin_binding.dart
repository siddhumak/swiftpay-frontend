import 'package:get/get.dart';

import '../controllers/admin_settings_controller.dart';
import '../controllers/compliance_controller.dart';
import '../controllers/document_review_controller.dart';
import '../controllers/merchant_detail_controller.dart';
import '../controllers/merchants_list_controller.dart';
import '../controllers/reconciliation_controller.dart';

class AdminBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MerchantsListController>(() => MerchantsListController());
    Get.lazyPut<MerchantDetailController>(() => MerchantDetailController());
    Get.lazyPut<DocumentReviewController>(() => DocumentReviewController());
    Get.lazyPut<ComplianceController>(() => ComplianceController());
    Get.lazyPut<ReconciliationController>(() => ReconciliationController());
    Get.lazyPut<AdminSettingsController>(() => AdminSettingsController());
  }
}

