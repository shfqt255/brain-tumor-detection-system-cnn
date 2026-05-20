import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://192.168.100.143:8000';

  /// GET / — health check
  static Future<String> getHome() async {
    final response = await http
        .get(Uri.parse('$baseUrl/'))
        .timeout(const Duration(seconds: 10));
    if (response.statusCode == 200) return response.body;
    throw Exception('Server error: ${response.statusCode}');
  }

  /// POST /predict — returns raw response body (JSON string or plain string)
  static Future<String> predict(File file) async {
    final uri = Uri.parse('$baseUrl/predict');
    final request = http.MultipartRequest('POST', uri);
    request.files.add(await http.MultipartFile.fromPath('file', file.path));

    final streamed = await request.send().timeout(const Duration(seconds: 30));
    final response = await http.Response.fromStream(streamed);

    if (response.statusCode == 200) {
      return response.body.trim(); // pass raw JSON to ResultCard
    } else if (response.statusCode == 422) {
      throw Exception('Validation error — check the file and try again.');
    } else {
      throw Exception('Prediction failed (${response.statusCode})');
    }
  }
}
