import 'package:get/get.dart';

import '../modules/auth/views/login_screen.dart';
import '../modules/auth/views/splash_screen.dart';
import '../modules/auth/views/signup_screen.dart';
import '../modules/dashboard/views/merchant_dashboard.dart';
import '../modules/dashboard/views/admin_dashboard.dart';
import '../modules/common/views/error_screen.dart';
import '../core/middlewares/auth_middleware.dart';
import '../core/middlewares/role_middleware.dart';
import '../modules/auth/bindings/auth_binding.dart';
import '../modules/dashboard/bindings/dashboard_binding.dart';
import '../modules/transactions/bindings/transactions_binding.dart';
import '../modules/transactions/views/transaction_details_screen.dart';
import '../modules/transactions/views/transactions_list_screen.dart';
import '../modules/mandates/bindings/mandates_binding.dart';
import '../modules/mandates/views/create_mandate_screen.dart';
import '../modules/mandates/views/mandates_list_screen.dart';
import '../modules/customers/bindings/customers_binding.dart';
import '../modules/customers/views/customer_details_screen.dart';
import '../modules/customers/views/customer_list_screen.dart';
import '../modules/customers/views/customer_onboarding_screen.dart';
import '../modules/kyc/bindings/kyc_binding.dart';
import '../modules/kyc/views/aadhaar_verification_screen.dart';
import '../modules/kyc/views/bank_verification_screen.dart';
import '../modules/kyc/views/gst_verification_screen.dart';
import '../modules/kyc/views/pan_verification_screen.dart';
import '../modules/notifications/bindings/notification_binding.dart';
import '../modules/notifications/views/notification_screen.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/language_theme_screen.dart';
import '../modules/settings/views/profile_screen.dart';
import '../modules/settings/views/settings_screen.dart';
import '../modules/admin/bindings/admin_binding.dart';
import '../modules/admin/views/compliance_screen.dart';
import '../modules/admin/views/document_review_screen.dart';
import '../modules/admin/views/merchant_detail_screen.dart';
import '../modules/admin/views/merchants_list_screen.dart';
import '../modules/admin/views/reconciliation_screen.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const dashboard = '/dashboard';
  static const adminDashboard = '/admin/dashboard';
  static const transactions = '/transactions';
  static const transactionDetails = '/transactions/:id';
  static const mandates = '/mandates';
  static const mandatesCreate = '/mandates/create';
  static const customers = '/customers';
  static const customerDetails = '/customers/:id';
  static const customerOnboarding = '/customers/onboarding';
  static const notifications = '/notifications';
  static const settings = '/settings';
  static const profile = '/profile';
  static const languageTheme = '/language-theme';
  static const kycAadhaar = '/kyc/aadhaar';
  static const kycPan = '/kyc/pan';
  static const kycGst = '/kyc/gst';
  static const kycBank = '/kyc/bank';
  static const adminMerchants = '/admin/merchants';
  static const adminMerchantDetails = '/admin/merchant/:id';
  static const adminDocuments = '/admin/documents';
  static const adminCompliance = '/admin/compliance';
  static const adminReconciliation = '/admin/reconciliation';
  static const adminSettings = '/admin/settings';
}

class AppPages {
  static final pages = <GetPage<dynamic>>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: '/signup',
      page: () => const SignupScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const MerchantDashboard(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: DashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const AdminDashboard(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['ADMIN']),
      ],
      binding: DashboardBinding(),
    ),
    // Merchant routes
    GetPage(
      name: AppRoutes.transactions,
      page: () => const TransactionsListScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: TransactionsBinding(),
    ),
    GetPage(
      name: AppRoutes.transactionDetails,
      page: () => const TransactionDetailsScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: TransactionsBinding(),
    ),
    GetPage(
      name: AppRoutes.mandates,
      page: () => const MandatesListScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: MandatesBinding(),
    ),
    GetPage(
      name: AppRoutes.mandatesCreate,
      page: () => const CreateMandateScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: MandatesBinding(),
    ),
    GetPage(
      name: AppRoutes.customers,
      page: () => const CustomerListScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: CustomersBinding(),
    ),
    GetPage(
      name: AppRoutes.customerDetails,
      page: () => const CustomerDetailsScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: CustomersBinding(),
    ),
    GetPage(
      name: AppRoutes.customerOnboarding,
      page: () => const CustomerOnboardingScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: CustomersBinding(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: NotificationBinding(),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.languageTheme,
      page: () => const LanguageThemeScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['MERCHANT']),
      ],
      binding: SettingsBinding(),
    ),
    // KYC routes (merchant-side tools)
    GetPage(
      name: AppRoutes.kycAadhaar,
      page: () => const AadhaarVerificationScreen(),
      binding: KycBinding(),
    ),
    GetPage(
      name: AppRoutes.kycPan,
      page: () => const PanVerificationScreen(),
      binding: KycBinding(),
    ),
    GetPage(
      name: AppRoutes.kycGst,
      page: () => const GstVerificationScreen(),
      binding: KycBinding(),
    ),
    GetPage(
      name: AppRoutes.kycBank,
      page: () => const BankVerificationScreen(),
      binding: KycBinding(),
    ),
    // Admin routes
    GetPage(
      name: AppRoutes.adminMerchants,
      page: () => const MerchantsListScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['ADMIN']),
      ],
      binding: AdminBinding(),
    ),
    GetPage(
      name: AppRoutes.adminMerchantDetails,
      page: () => const MerchantDetailScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['ADMIN']),
      ],
      binding: AdminBinding(),
    ),
    GetPage(
      name: AppRoutes.adminDocuments,
      page: () => const DocumentReviewScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['ADMIN']),
      ],
      binding: AdminBinding(),
    ),
    GetPage(
      name: AppRoutes.adminCompliance,
      page: () => const ComplianceScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['ADMIN']),
      ],
      binding: AdminBinding(),
    ),
    GetPage(
      name: AppRoutes.adminReconciliation,
      page: () => const ReconciliationScreen(),
      middlewares: [
        AuthMiddleware(),
        RoleMiddleware(allowedRoles: const ['ADMIN']),
      ],
      binding: AdminBinding(),
    ),
    GetPage(name: '/error', page: () => const ErrorScreen()),
  ];
}
