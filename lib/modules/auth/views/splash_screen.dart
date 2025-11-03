import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/colors.dart';

import '../controllers/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.alphaBlend(
                  AppColors.primary.withAlpha(32), AppColors.darkBackground),
              AppColors.primary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 84,
                width: 84,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface.withAlpha(32),
                  border: Border.all(color: AppColors.surface.withAlpha(90)),
                ),
                child: Icon(Icons.account_balance_wallet_outlined,
                    size: 40, color: AppColors.surface),
              ),
              const SizedBox(height: 16),
              Text('TrishPay',
                  style: TextStyle(
                      color: AppColors.surface,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      letterSpacing: .5)),
              const SizedBox(height: 8),
              Text('Unified Fintech SuperApp',
                  style: TextStyle(color: AppColors.surface.withAlpha(230))),
              const SizedBox(height: 28),
              const SizedBox(height: 28),
              SizedBox(
                width: 38,
                height: 38,
                child: CircularProgressIndicator(
                    valueColor:
                        AlwaysStoppedAnimation<Color>(AppColors.surface),
                    strokeWidth: 3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
