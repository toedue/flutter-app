import 'package:flutter/material.dart';

import 'theme.dart';

class AppDecorations {
  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: AppTheme.primaryDark.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];

  static BoxDecoration card({Color? color}) => BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: softShadow,
        border: Border.all(color: Colors.white.withValues(alpha: 0.8)),
      );

  static BoxDecoration get gradientHeader => const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primary, AppTheme.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      );

  static BoxDecoration get loginBackground => BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primary,
            AppTheme.primaryDark,
            AppTheme.primaryDark.withValues(alpha: 0.95),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      );
}
