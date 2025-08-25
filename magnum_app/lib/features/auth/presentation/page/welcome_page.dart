
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:magnum_app/app/router/app_router.dart';
import 'package:magnum_app/app/theme/app_colors.dart';
import 'package:magnum_app/app/theme/app_text_styles.dart';
import 'package:magnum_app/app/theme/components/primary_button.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset('assets/img/logo.png', height: 300),
              Text(
                'Bem vindo \nMagnum Bank',
                style: AppTextStyles.headline2.copyWith(fontSize: 42),
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 12),
              Text(
                'Aqui sua paixão vale mais',
                style: AppTextStyles.subtitle1.copyWith(color: AppColors.secondary),
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 160),
              PrimaryButton(text: 'Criar uma conta'.toUpperCase(), onPressed: () { context.push(AppRouter.signUpPage);}),              
              const SizedBox(height: 12),
              PrimaryButton(text: 'Possuo uma conta'.toUpperCase(), onPressed: () { context.push(AppRouter.login);}),
               const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
