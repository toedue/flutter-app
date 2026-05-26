class AppConstants {
  static const String appName = 'ASTU Campus';
  static const String universityName = 'Adama Science & Technology University';

  /// ASTU campus center (from Google Maps)
  static const double astuLatitude = 8.5613521;
  static const double astuLongitude = 39.2880321;
  static const double astuMapZoom = 16;

  /// Full Google Maps link — ASTU campus only
  static const String astuGoogleMapsUrl =
      'https://www.google.com/maps/search/?api=1&query=Adama+Science+and+Technology+University+ASTU+Main+Gate';

  /// Embeddable map (used inside the app WebView) — centered on ASTU, not nearby businesses
  static const String astuGoogleMapsEmbedUrl =
      'https://www.google.com/maps?q=Adama+Science+and+Technology+University+ASTU&z=17&output=embed';

  static String googleMapsPlaceUrl(double lat, double lng, {String? label}) {
    final q = label != null ? Uri.encodeComponent(label) : '$lat,$lng';
    return 'https://www.google.com/maps/search/?api=1&query=$q&query_place_id=&center=$lat,$lng&zoom=17';
  }

  static const String studentDemoId = 'student@astu.edu.et';
  static const String instructorDemoId = 'instructor@astu.edu.et';
  static const String adminDemoId = 'admin@astu.edu.et';
  static const String demoPassword = 'astu123';

  static const List<String> weekDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
  ];
}
