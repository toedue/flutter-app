import 'package:flutter/foundation.dart';

/// XAMPP API base URL — change only if your setup differs.
class ApiConfig {
  /// Your PC running XAMPP (Chrome / Windows app).
  static const String localPc = 'http://127.0.0.1/astu_campus_api';

  /// Android emulator → host machine XAMPP.
  static const String androidEmulator = 'http://10.0.2.2/astu_campus_api';

  static String get baseUrl {
    if (kIsWeb) return localPc;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return androidEmulator;
      default:
        return localPc;
    }
  }

  static String url(String path) {
    final p = path.startsWith('/') ? path : '/$path';
    return '$baseUrl$p';
  }
}
