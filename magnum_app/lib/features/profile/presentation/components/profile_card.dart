import 'package:flutter/material.dart';
import 'package:magnum_app/app/theme/app_colors.dart';

class ProfileActionCard extends StatelessWidget {
  final Widget icon;
  final String text;
  final VoidCallback onTap;

  const ProfileActionCard({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(
        12,
      ),
      child: Ink(
        decoration: BoxDecoration(
          color: AppColors.backgroundForm,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              const SizedBox(width: 16),
              icon,
              const SizedBox(width: 16),

              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              Icon(Icons.arrow_forward_ios, color: Colors.grey[600], size: 16),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }
}
