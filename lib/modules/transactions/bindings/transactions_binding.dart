import 'package:get/get.dart';

import '../controllers/transaction_detail_controller.dart';
import '../controllers/transactions_controller.dart';

class TransactionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TransactionsController>(() => TransactionsController());
    Get.lazyPut<TransactionDetailController>(() => TransactionDetailController());
  }
}

