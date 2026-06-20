import 'dart:convert';

import 'package:http/http.dart'
    as http;

import '../models/article_model.dart';

class ApiService {

  static Future<List<Article>>
      getNews() async {

    final url =
        Uri.parse(
      "https://api.spaceflightnewsapi.net/v4/articles/?limit=20",
    );

    final response =
        await http.get(url);

    final body =
        jsonDecode(
      response.body,
    );

    final List data =
        body["results"];

    return data
        .map(
          (e) =>
              Article.fromJson(
                  e),
        )
        .toList();
  }
}