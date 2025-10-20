import '../models/post_model.dart';

abstract class PostRemoteDataSource {
  /// Calls the https://jsonplaceholder.typicode.com/posts endpoint
  ///
  /// Throws a [ServerException] for all error codes
  Future<List<PostModel>> getPosts();

  /// Calls the https://jsonplaceholder.typicode.com/posts/{id} endpoint
  ///
  /// Throws a [ServerException] for all error codes
  Future<PostModel> getPost(int id);
}
