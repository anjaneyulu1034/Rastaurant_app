import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class FooDeeZLogo extends StatelessWidget {
  const FooDeeZLogo({
    super.key,
    this.size = 72,
    this.showBorder = true,
  });

  final double size;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.goldTint,
        borderRadius: BorderRadius.circular(size * 0.28),
        border: showBorder
            ? Border.all(color: AppColors.primary.withValues(alpha: 0.3))
            : null,
      ),
      alignment: Alignment.center,
      child: Text(
        'F',
        style: TextStyle(
          fontSize: size * 0.45,
          fontWeight: FontWeight.w900,
          color: AppColors.primary,
        ),
      ),
    );
  }
}

class FooDeeZWordmark extends StatelessWidget {
  const FooDeeZWordmark({super.key, this.fontSize = 28});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w900),
        children: const [
          TextSpan(text: 'Foo', style: TextStyle(color: AppColors.text)),
          TextSpan(text: 'DeeZ', style: TextStyle(color: AppColors.primary)),
        ],
      ),
    );
  }
}
