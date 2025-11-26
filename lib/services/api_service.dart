// services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/space_news_model.dart';

class ApiService {
  // Base URL cukup sampai v4, nanti kita sambung dengan endpoint
  static const String _baseUrl = 'https://api.spaceflightnewsapi.net/v4';
  Future<List<SpaceNews>> fetchNews(String endpoint) async {
    // Gabungkan Base URL dengan endpoint (articles/blogs/reports)
    final url = Uri.parse('$_baseUrl/$endpoint/');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);

        // Data ada di dalam key 'results' sesuai dokumentasi API v4
        final List<dynamic> results = jsonResponse['results'];

        return results.map((json) => SpaceNews.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load $endpoint');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
