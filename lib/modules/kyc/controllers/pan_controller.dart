import 'package:get/get.dart';

class PanController extends GetxController {
  final verified = false.obs;
  Future<void> verify(String pan) async {
    await Future.delayed(const Duration(milliseconds: 250));
    verified.value = true;
  }
}

