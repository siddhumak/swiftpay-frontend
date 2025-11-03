import '../../config/app_constants.dart';

class StorageService {
  String? _token;
  String? _role; // 'ADMIN' or 'MERCHANT'

  String? getToken() => _token;
  void setToken(String token) => _token = token;
  void clearToken() => _token = null;

  String? getRole() => _role;
  void setRole(String role) => _role = role;

  // Placeholder for secure storage compatibility
  Future<void> init() async {}

  // Keys (kept for later secure storage wiring)
  static const tokenKey = AppConstants.storageTokenKey;
}
