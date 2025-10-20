import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection_container.dart';
import '../cubit/posts_cubit.dart';
import '../widgets/posts_list.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        elevation: 0,
      ),
      body: BlocProvider(
        create: (_) => sl<PostsCubit>()..loadPosts(),
        child: BlocBuilder<PostsCubit, PostsState>(
          builder: (context, state) {
            if (state is PostsInitial || state is PostsLoading) {
              return const LoadingWidget();
            } else if (state is PostsLoaded) {
              return PostsList(posts: state.posts);
            } else if (state is PostsError) {
              return ErrorMessageWidget(
                message: state.message,
                onRetry: () => context.read<PostsCubit>().loadPosts(),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
