import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final step = 0.obs;
  final aadhaarVerified = false.obs;
  final panVerified = false.obs;
  final gstVerified = false.obs;
  final bankVerified = false.obs;

  void next() => step.value++;
  void prev() => step.value--;
}

