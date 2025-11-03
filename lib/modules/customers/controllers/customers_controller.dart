import 'package:get/get.dart';

class CustomersController extends GetxController {
  final customers = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    await Future.delayed(const Duration(milliseconds: 300));
    customers.assignAll(List.generate(15, (i) => {
          'id': 'cust_$i',
          'name': 'Customer $i',
          'kyc': i % 3 == 0 ? 'PENDING' : 'VERIFIED',
        }));
  }
}

