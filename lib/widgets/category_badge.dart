import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class CategoryBadge extends StatelessWidget {
  const CategoryBadge({
    super.key,
    required this.label,
    this.filled = false,
    this.dense = false,
  });

  final String label;
  final bool filled;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 8 : 10,
        vertical: dense ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: filled ? AppColors.ink : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: filled ? AppColors.ink : AppColors.stroke,
        ),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontFamily: 'Manrope',
          fontSize: dense ? 9 : 9.5,
          height: 1.1,
          letterSpacing: 1.3,
          fontWeight: FontWeight.w700,
          color: filled ? AppColors.onAccent : AppColors.inkSecondary,
        ),
      ),
    );
  }
}
