import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../config/constants.dart';
import '../config/theme.dart';

Widget buildPlatformMap({required double height}) {
  return _MobileGoogleMap(height: height);
}

class _MobileGoogleMap extends StatefulWidget {
  final double height;

  const _MobileGoogleMap({required this.height});

  @override
  State<_MobileGoogleMap> createState() => _MobileGoogleMapState();
}

class _MobileGoogleMapState extends State<_MobileGoogleMap> {
  late final WebViewController _controller;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) setState(() => _loading = false);
          },
          onWebResourceError: (err) {
            if (mounted) {
              setState(() {
                _loading = false;
                _error = err.description;
              });
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(AppConstants.astuGoogleMapsEmbedUrl));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          WebViewWidget(controller: _controller),
          if (_loading) _loadingOverlay(),
          if (_error != null && !_loading) _errorOverlay(_error!),
        ],
      ),
    );
  }
}

Widget _loadingOverlay() {
  return Container(
    color: AppTheme.surface,
    child: const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 12),
          Text('Loading ASTU map...'),
        ],
      ),
    ),
  );
}

Widget _errorOverlay(String error) {
  return Container(
    color: AppTheme.surface,
    padding: const EdgeInsets.all(16),
    child: Center(
      child: Text(
        'Map could not load. Use "Open in Google Maps" below.\n$error',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
      ),
    ),
  );
}
