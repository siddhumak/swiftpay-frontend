import 'package:get/get.dart';

class AadhaarController extends GetxController {
  final otpSent = false.obs;
  final verified = false.obs;

  Future<void> initiate() async {
    await Future.delayed(const Duration(milliseconds: 200));
    otpSent.value = true;
  }

  Future<void> verifyOtp(String otp) async {
    await Future.delayed(const Duration(milliseconds: 300));
    verified.value = true;
  }
}

