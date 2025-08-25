import 'package:flutter/material.dart';
import 'package:magnum_app/app/theme/app_text_styles.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String email;

  const ProfileHeader({
    super.key,
    required this.name,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.asset(
            'assets/img/avatar.png',
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 16),

        Text(
          name,
          style: AppTextStyles.headline2,
        ),
        const SizedBox(height: 4),

        Text(email, style: AppTextStyles.subtitle1,),
      ],
    );
  }
}
