// services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/space_news_model.dart'; // Import model baru

class ApiService {
  // Gunakan endpoint 'articles' sesuai permintaan
  static const String baseUrl =
      'https://api.spaceflightnewsapi.net/v4/articles/';

  Future<List<SpaceNews>> getAllNews() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        // Data ada di dalam key 'results'
        final List<dynamic> data = jsonResponse['results'];

        return data.map((json) => SpaceNews.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load space news');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
