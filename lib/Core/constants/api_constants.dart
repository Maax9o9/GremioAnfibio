class ApiConstants {
  // For Android emulator use 10.0.2.2; adjust if running on a device.
  static const String baseUrl = 'https://photonotes.duckdns.org';

  static Uri uri(String path) {
    return Uri.parse('$baseUrl$path');
  }
}
