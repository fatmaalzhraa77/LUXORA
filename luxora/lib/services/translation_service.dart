import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

import '../core/api_config.dart';

class TranslationService {
  const TranslationService();

  /// 🔥 Calls YOLO Flask API
  Future<Map<String, dynamic>> uploadTranslation({
    required File imageFile,
  }) async {
    // =========================
    // ✅ IMPORTANT FIX HERE
    // =========================
    final baseUrl = ApiConfig.mlBaseUrl;
    final uri = Uri.parse('$baseUrl/predict-yolo');

    final request = http.MultipartRequest('POST', uri);

    // 📦 Attach image
    request.files.add(
      await http.MultipartFile.fromPath(
        'image',
        imageFile.path,
        filename: path.basename(imageFile.path),
      ),
    );

    http.StreamedResponse streamedResponse;

    try {
      streamedResponse = await request.send();
    } on SocketException {
      throw Exception(
        'Cannot connect to ML server (check IP / server running)',
      );
    } on http.ClientException {
      throw Exception('Network error while calling ML API');
    }

    final responseBody = await streamedResponse.stream.bytesToString();

    // 🔴 DEBUG: catch wrong endpoint / HTML response
    if (streamedResponse.statusCode == 404 ||
        responseBody.contains('<html>')) {
      throw Exception(
        'YOLO endpoint not found (404)\n'
        'Check Flask route: /api/predict-yolo\n\n'
        'Response:\n$responseBody',
      );
    }

    // ❗ handle HTTP errors
    if (streamedResponse.statusCode < 200 ||
        streamedResponse.statusCode >= 300) {
      try {
        final errorJson = _decodeJsonObject(responseBody);
        throw Exception(_extractErrorMessage(errorJson, streamedResponse.statusCode));
      } catch (_) {
        throw Exception(
          'Request failed (HTTP ${streamedResponse.statusCode})\n$responseBody',
        );
      }
    }

    final json = _decodeJsonObject(responseBody);

    // =========================
    // ✅ SAFE RESPONSE PARSING
    // =========================
    final detectedObjects = (json['detected_objects'] as List? ?? [])
        .map((e) => e.toString())
        .toList();

    final translation = json['translation']?.toString() ?? '';

    return {
      "objects": detectedObjects,
      "translation": translation,
      "model": json['model']?.toString() ?? 'yolo',
      "raw": json,
    };
  }

  // =========================
  // JSON decode (SAFE)
  // =========================
  Map<String, dynamic> _decodeJsonObject(String source) {
    if (source.trim().isEmpty) {
      throw Exception('Empty response from server');
    }

    final decoded = jsonDecode(source);

    if (decoded is Map<String, dynamic>) {
      return decoded;
    }

    throw Exception('Invalid JSON structure:\n$source');
  }

  // =========================
  // Error handling
  // =========================
  String _extractErrorMessage(
    Map<String, dynamic> data,
    int statusCode,
  ) {
    final error = data['error']?.toString();
    if (error != null && error.isNotEmpty) {
      return error;
    }

    final message = data['message']?.toString();
    if (message != null && message.isNotEmpty) {
      return message;
    }

    return 'Request failed (HTTP $statusCode)';
  }
}