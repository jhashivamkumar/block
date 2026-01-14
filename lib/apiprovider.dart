import 'package:dio/dio.dart';
import 'post.dart';

class ApiProvider {
  final Dio _dio = Dio();
  final String _url = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<Post>> fetchPosts() async {
    try {
      final Response response = await _dio.get(_url);

      // response.data is List<dynamic>
      final List data = response.data as List;

      return data.map((e) => Post.fromJson(e as Map<String, dynamic>)).toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}




