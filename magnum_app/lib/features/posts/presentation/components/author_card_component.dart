import 'package:flutter/material.dart';
import 'package:magnum_app/app/theme/app_colors.dart';
import 'package:magnum_app/app/theme/app_text_styles.dart';

class AuthorCard extends StatelessWidget {
  final String authorName;

  const AuthorCard({
    super.key,
    required this.authorName,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.backgroundForm,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      elevation: 0,
      margin: const EdgeInsets.symmetric( vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Author', style: AppTextStyles.subtitle1),
            const SizedBox(height: 16),
            Row(
              children: [
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      authorName,
                      style: AppTextStyles.subtitle1.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
