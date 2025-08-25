
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:magnum_app/app/router/app_router.dart';
import 'package:magnum_app/app/theme/app_colors.dart';
import 'package:magnum_app/app/theme/app_text_styles.dart';
import 'package:lottie/lottie.dart';
import 'package:magnum_app/core/shared/storage_preferences.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  late final IFlutterStorage controller;

  @override
  void initState() {
    super.initState();
    controller = GetIt.I<IFlutterStorage>();
    goApp();
  }

  goApp() async {
    Future.delayed(const Duration(seconds: 2));
    final user =await controller.read(key: 'user.email');
    if (user != null) {
      context.go(AppRouter.home);
    } else {
      context.go(AppRouter.welcome);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      child: Column(
        children: [
          const Spacer(),
          Image.asset('assets/img/logo.png', height: 300),
          Text(
            'Magnum Bank',
            style: AppTextStyles.headline1,
          ),
          Lottie.asset('assets/lottie/loading.json', height: 200),
          const Spacer(),
        ],
      ),
    );
  }
}
