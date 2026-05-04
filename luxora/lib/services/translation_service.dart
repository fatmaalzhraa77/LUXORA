import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import '../core/api_config.dart';
import '../core/auth_storage.dart';

class TranslationService {
  const TranslationService();

  Future<String> uploadTranslation({
    required File imageFile,
    required String translatedText,
    String? originalText,
    double? confidenceScore,
  }) async {
    final token = await AuthStorage.getToken();
    if (token == null || token.isEmpty) {
      throw Exception('Please login first.');
    }

    final uri = Uri.parse('${ApiConfig.apiBaseUrl}/translations');
    final request = http.MultipartRequest('POST', uri)
      ..headers['Authorization'] = 'Bearer $token'
      ..headers['Accept'] = 'application/json'
      ..headers['X-Requested-With'] = 'XMLHttpRequest'
      ..fields['translated_text'] = translatedText;

    if (originalText != null && originalText.trim().isNotEmpty) {
      request.fields['original_text'] = originalText;
    }

    if (confidenceScore != null) {
      request.fields['confidence_score'] = confidenceScore.toString();
    }

    request.files.add(
      await http.MultipartFile.fromPath(
        'image',
        imageFile.path,
        filename: path.basename(imageFile.path),
      ),
    );

    late final http.StreamedResponse streamedResponse;
    try {
      streamedResponse = await request.send();
    } on http.ClientException catch (_) {
      throw Exception(_networkErrorMessage());
    } on SocketException catch (_) {
      throw Exception(_networkErrorMessage());
    }
    final responseBody = await streamedResponse.stream.bytesToString();
    final json = _decodeJsonObject(responseBody);

    if (streamedResponse.statusCode < 200 || streamedResponse.statusCode >= 300) {
      throw Exception(_extractErrorMessage(json, streamedResponse.statusCode));
    }

    final text = json['translated_text']?.toString();
    if (text == null || text.trim().isEmpty) {
      throw Exception('Backend did not return translated text.');
    }

    return text;
  }

  Map<String, dynamic> _decodeJsonObject(String source) {
    if (source.trim().isEmpty) {
      return <String, dynamic>{};
    }

    final decoded = jsonDecode(source);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }

    return <String, dynamic>{};
  }

  String _extractErrorMessage(Map<String, dynamic> data, int statusCode) {
    if (data['message'] is String && (data['message'] as String).isNotEmpty) {
      return data['message'] as String;
    }

    final errors = data['errors'];
    if (errors is Map<String, dynamic>) {
      for (final value in errors.values) {
        if (value is List && value.isNotEmpty) {
          return value.first.toString();
        }
      }
    }

    return 'Request failed (HTTP $statusCode).';
  }

  String _networkErrorMessage() {
    return 'Unable to reach backend API. Check API_BASE_URL, backend server status, and CORS settings.';
  }
}
