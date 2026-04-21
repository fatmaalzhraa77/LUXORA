class ApiConfig {
  ApiConfig._();

  /// 🔥 لازم يكون IP بتاع اللابتوب مش 127.0.0.1
  static const String baseUrl = 'http://192.168.1.16:8000/api';

  static String get apiBaseUrl => baseUrl;

  static String get origin {
    String url = baseUrl.trim();

    if (url.endsWith('/')) {
      url = url.substring(0, url.length - 1);
    }

    if (url.endsWith('/api')) {
      return url.substring(0, url.length - 4);
    }

    return url;
  }

  static String getImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) return path;

    final cleanPath = path.startsWith('/') ? path : '/$path';
    return '$origin$cleanPath';
  }
}