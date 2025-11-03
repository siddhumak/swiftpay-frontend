import 'dart:async';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  final notifications = <String>[].obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      notifications.add('Event at ${DateTime.now()}');
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}

