import 'package:flutter/material.dart';

import 'astu_google_map_mobile.dart'
    if (dart.library.html) 'astu_google_map_web.dart' as platform;

/// Google Map for ASTU — WebView on phone, iframe on Chrome/web.
class AstuGoogleMap extends StatelessWidget {
  final double height;

  const AstuGoogleMap({super.key, this.height = 280});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: platform.buildPlatformMap(height: height),
    );
  }
}
