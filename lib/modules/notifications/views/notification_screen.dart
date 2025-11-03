import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/notification_controller.dart';

class NotificationScreen extends GetView<NotificationController> {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(NotificationController());
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: Obx(() => ListView.builder(
            itemCount: ctrl.notifications.length,
            itemBuilder: (_, i) => ListTile(
              leading: const Icon(Icons.notifications),
              title: Text(ctrl.notifications[i]),
            ),
          )),
    );
  }
}

