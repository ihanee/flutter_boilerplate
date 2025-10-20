import 'package:flutter/material.dart';
import '../../domain/entities/post.dart';
import 'post_item.dart';

class PostsList extends StatelessWidget {
  final List<Post> posts;

  const PostsList({super.key, required this.posts});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        // You can add refresh logic here
      },
      child: ListView.builder(
        itemCount: posts.length,
        padding: const EdgeInsets.all(8),
        itemBuilder: (context, index) {
          return PostItem(post: posts[index]);
        },
      ),
    );
  }
}
