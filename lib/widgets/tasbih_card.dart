import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import 'primary_button.dart';
import 'icon_square_button.dart';

class TasbihCard extends StatelessWidget {
  final String backgroundImage; // NEW
  final String zikrText;
  final String timerText;
  final int count;
  final bool isRunning;

  final VoidCallback onReset;
  final VoidCallback onStop;
  final VoidCallback onPause;

  const TasbihCard({
    super.key,
    required this.backgroundImage,
    required this.zikrText,
    required this.timerText,
    required this.count,
    required this.isRunning,
    required this.onReset,
    required this.onStop,
    required this.onPause,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radius24),
        boxShadow: const [
          BoxShadow(
            blurRadius: 16,
            offset: Offset(0, 10),
            color: AppColors.shadow,
          ),
        ],
        image: DecorationImage(
          image: AssetImage(backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        // overlay for readability
        padding: const EdgeInsets.all(AppSpacing.card),
        decoration: BoxDecoration(
          color: AppColors.purple.withOpacity(0.72),
          borderRadius: BorderRadius.circular(AppSpacing.radius24),
        ),
        child: Column(
          children: [
            const SizedBox(height: 6),

            Text(
              zikrText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppColors.white,
              ),
            ),

            const SizedBox(height: AppSpacing.gap12),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.22),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                timerText,
                style: const TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.gap16),

            const Text(
              'Tasbih Counter',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColors.white,
              ),
            ),

            const SizedBox(height: AppSpacing.gap12),

            Text(
              count.toString().padLeft(3, '0'),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: AppColors.white,
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: AppSpacing.gap16),

            Container(
              height: 46,
              width: 180,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.purpleDark.withOpacity(0.55),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Align(
                alignment: isRunning ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  width: 40,
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.gap16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconSquareButton(icon: Icons.refresh_rounded, onTap: onReset),
                PrimaryButton(text: 'Stop', onTap: onStop, height: 44),
                IconSquareButton(icon: Icons.pause_rounded, onTap: onPause),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
