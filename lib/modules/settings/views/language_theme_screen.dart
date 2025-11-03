import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/language_theme_controller.dart';

class LanguageThemeScreen extends GetView<LanguageThemeController> {
  const LanguageThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(LanguageThemeController());
    return Scaffold(
      appBar: AppBar(title: const Text('Language & Theme')),
      body: Obx(() => Column(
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
          )),
    );
  }
}

