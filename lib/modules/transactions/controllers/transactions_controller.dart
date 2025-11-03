import 'package:get/get.dart';

class TransactionsController extends GetxController {
  final isLoading = false.obs;
  final filterStatus = RxnString();
  final dateRange = RxnString();
  final transactions = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 300));
    transactions.assignAll(List.generate(20, (i) => {
          'id': 'txn_$i',
          'amount': 1000 * (i + 1),
          'status': i % 3 == 0 ? 'FAILED' : 'SUCCESS',
          'createdAt': DateTime.now().subtract(Duration(minutes: i * 10)),
        }));
    isLoading.value = false;
  }
}

