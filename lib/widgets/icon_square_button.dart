import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class IconSquareButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const IconSquareButton({
    super.key,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(AppSpacing.radius16),
      elevation: 6,
      shadowColor: AppColors.shadow,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radius16),
        onTap: onTap,
        child: SizedBox(
          height: 44,
          width: 56,
          child: Icon(icon, color: AppColors.purpleDark),
        ),
      ),
    );
  }
}
