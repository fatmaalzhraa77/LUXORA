import 'package:flutter/foundation.dart';

class ApiConfig {
  ApiConfig._();

  // =========================
  // 🌐 BACKEND (8000)
  // =========================
  static String get baseUrl {
    const fromEnv = String.fromEnvironment('BACKEND_URL');
    if (fromEnv.isNotEmpty) return fromEnv;

    if (kIsWeb) {
      return 'http://localhost:8000/api';
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return 'http://192.168.1.16:8000/api';
      default:
        return 'http://localhost:8000/api';
    }
  }

  // =========================
  // 🧠 ML (5000)
  // =========================
  static String get mlBaseUrl {
    const fromEnv = String.fromEnvironment('ML_URL');
    if (fromEnv.isNotEmpty) return fromEnv;

    if (kIsWeb) {
      return 'http://localhost:5000/api';
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return 'http://192.168.1.16:5000/api';
      default:
        return 'http://localhost:5000/api';
    }
  }

  // =========================
  // 🔥 BACKWARD COMPATIBILITY (IMPORTANT)
  // =========================

  static String get apiBaseUrl => baseUrl;

  static String get origin => baseUrl.replaceAll('/api', '');

  static String get backendBaseUrl => baseUrl;
}