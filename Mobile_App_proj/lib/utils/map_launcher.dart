import 'package:url_launcher/url_launcher.dart';

import '../config/constants.dart';

Future<void> openAstuInGoogleMaps() async {
  await launchUrl(
    Uri.parse(AppConstants.astuGoogleMapsUrl),
    mode: LaunchMode.externalApplication,
  );
}

Future<void> openCoordinatesInGoogleMaps(
  double lat,
  double lng, {
  String? label,
}) async {
  final uri = Uri.parse(
    AppConstants.googleMapsPlaceUrl(lat, lng, label: label),
  );
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
