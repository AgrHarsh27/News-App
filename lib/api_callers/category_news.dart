import 'dart:convert';

import 'package:newsapp/Models/categorywise_news_headlines.dart';
import 'package:http/http.dart' as http;

class CategoryNews {
  Future<CategorywiseNewsModel> categorywiseNews({
    required String category,
  }) async {
    String url =
        'https://newsapi.org/v2/everything?q=$category&apiKey=ea2f24fb5833445f85446d5375ee1082';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return CategorywiseNewsModel.fromJson(body);
    }
    throw Exception('Error');
  }
}
