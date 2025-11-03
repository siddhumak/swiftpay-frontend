import 'package:get/get.dart';

class TransactionDetailController extends GetxController {
  final id = ''.obs;
  final detail = Rxn<Map<String, dynamic>>();

  void load(String txnId) async {
    id.value = txnId;
    await Future.delayed(const Duration(milliseconds: 200));
    detail.value = {
      'id': txnId,
      'amount': 42000,
      'status': 'SUCCESS',
      'method': 'UPI',
      'createdAt': DateTime.now().subtract(const Duration(hours: 1)),
    };
  }
}

