import 'package:dio/dio.dart';

class ApiService {
  // УВАГА: Замініть 'lab12-vlad' на вашу назву з requestcatcher.com
  final String _baseUrl = 'https://lab12.requestcatcher.com/test';
  final Dio _dio = Dio();

  // Метод для відправки POST запиту
  Future<void> postData(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/$endpoint',
        data: data,
      );
      print('Response: ${response.statusCode} ${response.statusMessage}');
    } catch (e) {
      print('Error sending data: $e');
      rethrow; // Прокидаємо помилку далі, щоб обробити її в UI
    }
  }
}
