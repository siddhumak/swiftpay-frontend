import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/settings_controller.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(SettingsController());
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Obx(() => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SwitchListTile(
                  value: ctrl.isDark.value,
                  onChanged: (v) => ctrl.isDark.value = v,
                  title: const Text('Dark Mode'),
                ),
                DropdownButton<String>(
                  value: ctrl.language.value,
                  items: const [
                    DropdownMenuItem(value: 'en', child: Text('English')),
                    DropdownMenuItem(value: 'hi', child: Text('Hindi')),
                  ],
                  onChanged: (v) => ctrl.language.value = v ?? 'en',
                ),
              ],
            ),
          )),
    );
  }
}

