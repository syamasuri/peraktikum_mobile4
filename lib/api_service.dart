import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:adesamsuritugas4/article_model.dart';

class ApiService {
  static const _apiKey= '7471976f73c64077b8cb6fcc567680b6';
  static const _baseName= 'https://newsapi.org/v2/everything?q=indonesia&sortBy=publishedAt&apiKey=$_apiKey';

  Future<List<Article>> fetchArticle() async{
    try{
      final response = await http.get(Uri.parse(_baseName));
      if(response.statusCode == 200){
        final Map<String, dynamic> json = jsonDecode(response.body);
        final List<dynamic> articlesJson = json['articles'];
        return articlesJson.map((json) => Article.fromJson(json)).toList();
      }else{
        throw Exception('Failed to load Articles');
      }

    }catch(e){
      throw Exception('Failed to Connect to server: $e');
    }
  }
}