import 'package:flutter/material.dart';

import '../config/theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showLabel;
  final bool onDarkBackground;

  const AppLogo({
    super.key,
    this.size = 48,
    this.showLabel = false,
    this.onDarkBackground = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.primary, AppTheme.primaryDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primary.withValues(alpha: 0.35),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            Icons.school_rounded,
            color: Colors.white,
            size: size * 0.55,
          ),
        ),
        if (showLabel) ...[
          const SizedBox(height: 12),
          Text(
            'ASTU Campus',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: onDarkBackground ? Colors.white : AppTheme.primaryDark,
                ),
          ),
        ],
      ],
    );
  }
}
