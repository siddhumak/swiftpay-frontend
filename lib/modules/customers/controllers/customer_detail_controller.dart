import 'package:get/get.dart';

class CustomerDetailController extends GetxController {
  final detail = Rxn<Map<String, dynamic>>();

  void load(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    detail.value = {
      'id': id,
      'name': 'Customer Name',
      'kyc': 'VERIFIED',
    };
  }
}

