import 'dart:convert';

import 'package:bloc_api/model/post_model.dart';
import 'package:http/http.dart' as http;

class PostService {
  final url = "https://jsonplaceholder.typicode.com/posts";

  Future<List<Post>> getPosts() async {
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
      },
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      print("Status Code: ${response.statusCode}");
      print("Body: ${response.body}");
      return data.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception("failed to get posts");
    }
  }
}
