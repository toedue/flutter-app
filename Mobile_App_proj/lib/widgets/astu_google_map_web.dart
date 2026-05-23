import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

import '../config/constants.dart';
import '../config/theme.dart';

const _viewType = 'astu-google-map-iframe';
bool _registered = false;

void _registerIframe() {
  if (_registered) return;
  _registered = true;
  ui_web.platformViewRegistry.registerViewFactory(
    _viewType,
    (int viewId) {
      final iframe = web.HTMLIFrameElement()
        ..src = AppConstants.astuGoogleMapsEmbedUrl
        ..style.border = 'none'
        ..style.width = '100%'
        ..style.height = '100%'
        ..allowFullscreen = true;
      return iframe;
    },
  );
}

Widget buildPlatformMap({required double height}) {
  _registerIframe();
  return SizedBox(
    height: height,
    width: double.infinity,
    child: const HtmlElementView(viewType: _viewType),
  );
}

/// Placeholder if iframe fails to register (should not happen on web).
Widget buildMapFallback({required double height}) {
  return Container(
    height: height,
    color: AppTheme.surface,
    alignment: Alignment.center,
    child: const Text('ASTU Campus Map'),
  );
}
