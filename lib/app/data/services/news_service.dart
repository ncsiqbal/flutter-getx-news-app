import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class NewsService {
  final String apiKey = "907e68be142a4312a6fd14b90b758fe8";
  final String baseUrl = "https://newsapi.org/v2";

  Future<List<Article>> fetchTopHeadlines() async {
    final url = Uri.parse("$baseUrl/top-headlines?country=us&apiKey=$apiKey");

    print("FETCHING: $url"); // debug

    final response = await http.get(url);

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode != 200) {
      throw Exception("Gagal mengambil data: ${response.statusCode}");
    }

    final data = jsonDecode(response.body);

    if (data["status"] != "ok") {
      throw Exception("API Error: ${data["message"]}");
    }

    List<Article> articles = (data["articles"] as List)
        .map((e) => Article.fromJson(e))
        .toList();

    return articles;
  }
}
