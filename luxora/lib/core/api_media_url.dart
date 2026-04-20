import 'api_config.dart';

/// Resolves Laravel image paths for use in [Image.network].
///
/// - Absolute `http(s)://` URLs are returned unchanged.
/// - Relative paths like `/storage/foo.jpg` are prefixed with [ApiConfig.origin].
class ApiMediaUrl {
  ApiMediaUrl._();

  static String? resolve(String? path) {
    if (path == null || path.trim().isEmpty) {
      return null;
    }
    final p = path.trim();
    if (p.startsWith('http://') || p.startsWith('https://')) {
      return p;
    }
    final origin = ApiConfig.origin;
    final suffix = p.startsWith('/') ? p : '/$p';
    return '$origin$suffix';
  }
}
