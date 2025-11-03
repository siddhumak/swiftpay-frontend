import 'package:get/get.dart';

class GstController extends GetxController {
  final verified = false.obs;
  Future<void> verify(String gst) async {
    await Future.delayed(const Duration(milliseconds: 250));
    verified.value = true;
  }
}

