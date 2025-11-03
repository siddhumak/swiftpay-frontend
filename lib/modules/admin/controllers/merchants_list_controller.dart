import 'package:get/get.dart';

class MerchantsListController extends GetxController {
  final merchants = <Map<String, dynamic>>[].obs;
  @override
  void onInit() {
    super.onInit();
    merchants.assignAll(List.generate(12, (i) => {
          'id': 'm$i',
          'name': 'Merchant $i',
          'status': i % 2 == 0 ? 'APPROVED' : 'PENDING',
        }));
  }
}

