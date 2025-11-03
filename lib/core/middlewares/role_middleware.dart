import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/storage_service.dart';

class RoleMiddleware extends GetMiddleware {
  RoleMiddleware({required this.allowedRoles});
  final List<String> allowedRoles;

  @override
  RouteSettings? redirect(String? route) {
    final storage = Get.find<StorageService>();
    final role = storage.getRole();
    if (role == null || !allowedRoles.contains(role)) {
      return const RouteSettings(name: '/error');
    }
    return null;
  }
}
