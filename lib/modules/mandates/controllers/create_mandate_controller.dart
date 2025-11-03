import 'package:get/get.dart';

class CreateMandateController extends GetxController {
  final isSubmitting = false.obs;
  final status = 'IDLE'.obs;

  Future<void> submit() async {
    isSubmitting.value = true;
    status.value = 'PENDING';
    await Future.delayed(const Duration(milliseconds: 800));
    status.value = 'ACTIVE';
    isSubmitting.value = false;
  }
}

