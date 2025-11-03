import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/profile_controller.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(ProfileController());
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Obx(() => Center(child: Text('Name: ${ctrl.name.value}'))),
    );
  }
}

