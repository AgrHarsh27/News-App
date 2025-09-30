import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:newsapp/Models/news_channel_headlines_model.dart';
import 'package:flutter/material.dart';

class NewsRepositories {
  Future<NewsChannelsHeadlinesModel> fetchNewsChannelAPI({
    required String source,
  }) async {
    String url =
        'https://newsapi.org/v2/top-headlines?sources=$source&apiKey=ea2f24fb5833445f85446d5375ee1082';
    final response = await http.get(Uri.parse(url));
    debugPrint(response.body);
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return NewsChannelsHeadlinesModel.fromJson(body);
    }
    throw Exception('Error');
  }
}
