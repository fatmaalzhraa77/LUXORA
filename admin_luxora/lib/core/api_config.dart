import 'package:flutter/foundation.dart';

class ApiConfig {
  const ApiConfig._();

  // Override at runtime:
  // flutter run --dart-define=API_BASE_URL=http://YOUR_BACKEND_HOST:8000
  static String get baseUrl {
    const fromEnv = String.fromEnvironment('API_BASE_URL');
    if (fromEnv.isNotEmpty) {
      return fromEnv;
    }

    if (kIsWeb) {
      return 'http://localhost:8000';
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return 'http://10.0.2.2:8000';
      default:
        return 'http://localhost:8000';
    }
  }

  static String get apiBaseUrl => '$baseUrl/api';
}
