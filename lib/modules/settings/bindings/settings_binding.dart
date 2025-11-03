import 'package:get/get.dart';

import '../controllers/language_theme_controller.dart';
import '../controllers/profile_controller.dart';
import '../controllers/settings_controller.dart';

class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsController>(() => SettingsController());
    Get.lazyPut<ProfileController>(() => ProfileController());
    Get.lazyPut<LanguageThemeController>(() => LanguageThemeController());
  }
}

