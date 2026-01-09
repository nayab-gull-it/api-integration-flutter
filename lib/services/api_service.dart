import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';
import '../models/user_model.dart';

class ApiService {
  static const String postUrl =
      'https://jsonplaceholder.typicode.com/posts';
  static const String userUrl =
      'https://jsonplaceholder.typicode.com/users/1';

  Future<List<Post>> fetchPosts() async {
    final response = await http.get(Uri.parse(postUrl));

    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => Post.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }

  Future<User> fetchUser() async {
    final response = await http.get(Uri.parse(userUrl));

    if (response.statusCode == 200) {
      return User.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load user');
    }
  }
}
