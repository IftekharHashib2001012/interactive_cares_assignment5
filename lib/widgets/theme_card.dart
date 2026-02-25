import 'package:flutter/material.dart';
import '../theme/app_spacing.dart';

class ThemeCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool selected;

  const ThemeCard({
    super.key,
    required this.child,
    this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radius20),
        border: Border.all(
          color: selected ? Colors.white : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          if (selected)
            const BoxShadow(
              blurRadius: 14,
              offset: Offset(0, 8),
              color: Color(0x26000000),
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radius20),
        child: Material(
          child: InkWell(
            onTap: onTap,
            child: SizedBox(height: 110, child: child),
          ),
        ),
      ),
    );
  }
}
