/// Central configuration for the Slyce app.
///
/// Call [AppConfig.init] in [main] once your backend team provides the API key:
///
/// ```dart
/// void main() {
///   AppConfig.init(
///     apiKey: 'YOUR_API_KEY_HERE',
///     baseUrl: 'https://api.slyce.app/v1',
///   );
///   runApp(const SlyceApp());
/// }
/// ```
class AppConfig {
  AppConfig._();

  static String _apiKey = '';
  static String _baseUrl = 'https://api.slyce.app/v1'; // update when backend is ready

  static String get apiKey => _apiKey;
  static String get baseUrl => _baseUrl;

  static void init({required String apiKey, String? baseUrl}) {
    _apiKey = apiKey;
    if (baseUrl != null) _baseUrl = baseUrl;
  }
}
