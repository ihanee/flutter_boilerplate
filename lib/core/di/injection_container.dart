import 'package:get_it/get_it.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/api_service.dart';
import '../network/dio_client.dart';
import '../network/network_info.dart';
import '../network/network_info_impl.dart';
import '../../features/posts/data/datasources/post_local_data_source.dart';
import '../../features/posts/data/datasources/post_local_data_source_impl.dart';
import '../../features/posts/data/datasources/post_remote_data_source.dart';
import '../../features/posts/data/datasources/post_remote_data_source_impl.dart';
import '../../features/posts/data/repositories/post_repository_impl.dart';
import '../../features/posts/domain/repositories/post_repository.dart';
import '../../features/posts/domain/usecases/get_post.dart';
import '../../features/posts/domain/usecases/get_posts.dart';
import '../../features/posts/presentation/cubit/posts_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Posts
  // Cubit
  sl.registerFactory(
    () => PostsCubit(getPosts: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetPosts(sl()));
  sl.registerLazySingleton(() => GetPost(sl()));

  // Repository
  sl.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<PostRemoteDataSource>(
    () => PostRemoteDataSourceImpl(apiService: sl()),
  );

  sl.registerLazySingleton<PostLocalDataSource>(
    () => PostLocalDataSourceImpl(sharedPreferences: sl()),
  );

  //! Core
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl()),
  );

  sl.registerLazySingleton<ApiService>(
    () => ApiService(sl()),
  );

  sl.registerLazySingleton<DioClient>(
    () => DioClient(),
  );

  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Connectivity());
}
