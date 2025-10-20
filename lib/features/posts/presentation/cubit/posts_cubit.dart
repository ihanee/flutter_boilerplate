import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/post.dart';
import '../../domain/usecases/get_posts.dart';

part 'posts_state.dart';

class PostsCubit extends Cubit<PostsState> {
  final GetPosts getPosts;

  PostsCubit({required this.getPosts}) : super(PostsInitial());

  Future<void> loadPosts() async {
    emit(PostsLoading());

    final failureOrPosts = await getPosts(NoParams());

    failureOrPosts.fold(
      (failure) => emit(PostsError(_mapFailureToMessage(failure))),
      (posts) => emit(PostsLoaded(posts)),
    );
  }

  Future<void> refreshPosts() async {
    emit(PostsLoading());
    await loadPosts();
  }

  String _mapFailureToMessage(Failure failure) {
    return switch (failure) {
      ServerFailure() => 'Server Failure',
      CacheFailure() => 'Cache Failure',
      NetworkFailure() => 'Network Failure',
      _ => 'Unexpected Error',
    };
  }
}
