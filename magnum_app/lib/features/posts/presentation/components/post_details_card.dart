import 'package:flutter/material.dart';
import 'package:magnum_app/app/theme/app_colors.dart';
import 'package:magnum_app/app/theme/app_text_styles.dart';

class PostDetailsCard extends StatelessWidget {
  final String title;
  final String body;

  const PostDetailsCard({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: AppColors.backgroundForm,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.subtitle1.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 22),
                Text(body, style: AppTextStyles.body),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
