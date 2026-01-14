import 'apiprovider.dart';
import 'post.dart';

class ApiRepository {
  final _provider = ApiProvider();

  Future<List<Post>> fetchPosts() => _provider.fetchPosts();
}
