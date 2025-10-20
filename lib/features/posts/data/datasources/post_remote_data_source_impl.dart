import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_service.dart';
import '../models/post_model.dart';
import 'post_remote_data_source.dart';

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final ApiService apiService;

  PostRemoteDataSourceImpl({required this.apiService});

  @override
  Future<List<PostModel>> getPosts() async {
    return await apiService.get<List<PostModel>>(
      ApiConstants.postsEndpoint,
      fromJson: (data) {
        final List<dynamic> jsonList = data as List<dynamic>;
        return jsonList.map((json) => PostModel.fromJson(json)).toList();
      },
    );
  }

  @override
  Future<PostModel> getPost(int id) async {
    return await apiService.get<PostModel>(
      '${ApiConstants.postsEndpoint}/$id',
      fromJson: (data) => PostModel.fromJson(data),
    );
  }
}
