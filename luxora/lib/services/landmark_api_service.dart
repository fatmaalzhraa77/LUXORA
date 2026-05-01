import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class LandmarkApiService {
  static const String baseUrl = "http://192.168.1.16:5000";

  static Future<Map<String, dynamic>> predict(File imageFile) async {
    try {
      final uri = Uri.parse('$baseUrl/api/predict');

      final request = http.MultipartRequest('POST', uri)
        ..files.add(
          await http.MultipartFile.fromPath(
            'image',
            imageFile.path,
          ),
        );

      // ⏱️ timeout مهم
      final response = await request.send().timeout(
        const Duration(seconds: 20),
      );

      final responseBody = await response.stream.bytesToString();

      // 🧠 debug (هتفيدك لو في مشكلة)
      print("STATUS: ${response.statusCode}");
      print("BODY: $responseBody");

      if (response.statusCode == 200) {
        return jsonDecode(responseBody);
      } else {
        throw Exception("Server Error ${response.statusCode}");
      }
    } on SocketException {
      throw Exception("No Internet / Server not reachable");
    } on FormatException {
      throw Exception("Invalid response from server");
    } catch (e) {
      throw Exception("Unexpected Error: $e");
    }
  }
}