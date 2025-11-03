import 'package:get/get.dart';

class BankController extends GetxController {
  final verified = false.obs;
  Future<void> verify(String account) async {
    await Future.delayed(const Duration(milliseconds: 250));
    verified.value = true;
  }
}

