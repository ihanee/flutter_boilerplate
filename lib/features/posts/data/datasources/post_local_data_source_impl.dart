import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exceptions.dart';
import '../models/post_model.dart';
import 'post_local_data_source.dart';

const cachedPostsKey = 'CACHED_POSTS';

class PostLocalDataSourceImpl implements PostLocalDataSource {
  final SharedPreferences sharedPreferences;

  PostLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<PostModel>> getLastPosts() {
    final jsonString = sharedPreferences.getString(cachedPostsKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return Future.value(
        jsonList.map((json) => PostModel.fromJson(json)).toList(),
      );
    } else {
      throw CacheException('No cached data found');
    }
  }

  @override
  Future<void> cachePosts(List<PostModel> postsToCache) {
    final jsonList = postsToCache
        .map((post) => {
              'id': post.id,
              'title': post.title,
              'body': post.body,
              'userId': post.userId,
            })
        .toList();

    return sharedPreferences.setString(
      cachedPostsKey,
      json.encode(jsonList),
    );
  }
}
