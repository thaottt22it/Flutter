
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

// Manages fetching news articles from the NewsAPI.
class NewsService {
  // NOTE: Replace with your own API key from https://newsapi.org/
  final String _apiKey = '059f9f227c7749468dabcc7ee09931ba';
  final String _baseUrl = 'https://newsapi.org/v2/top-headlines';

  // Fetches top headline articles from the API.
  Future<List<Article>> fetchArticles() async {
    final response = await http.get(Uri.parse('$_baseUrl?country=us&apiKey=$_apiKey'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> articlesJson = data['articles'];
      return articlesJson.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load articles');
    }
  }
}
