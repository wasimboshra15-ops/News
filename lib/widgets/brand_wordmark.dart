import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class BrandWordmark extends StatelessWidget {
  const BrandWordmark({super.key, this.fontSize = 30});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          'News',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontSize: fontSize,
            height: 1,
            fontWeight: FontWeight.w600,
            letterSpacing: -1.2,
            color: AppColors.ink,
          ),
        ),
        Text(
          '.',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontSize: fontSize,
            height: 1,
            fontWeight: FontWeight.w600,
            color: AppColors.inkMuted,
          ),
        ),
      ],
    );
  }
}
