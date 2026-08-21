import 'package:api_integrations/provider/post_provider.dart';
import 'package:api_integrations/veiw/posts/add_post_screen.dart';
import 'package:api_integrations/veiw/posts/post_details_page.dart';
import 'package:api_integrations/components/error_veiw.dart';
import 'package:api_integrations/veiw/posts/widget/post_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostListScreen extends StatefulWidget {
  const PostListScreen({super.key});

  @override
  State<PostListScreen> createState() => _PostListScreenState();
}

class _PostListScreenState extends State<PostListScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostProvider>().fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        actions: [
          //     // Search will be added later.
          // IconButton(
          //   onPressed: () {
          //   },
          //   icon: const Icon(Icons.search_rounded),
          // ),
        ],
      ),

      body: Consumer<PostProvider>(
        builder: (context, provider, child) {
          switch (provider.status) {
            case PostStatus.initial:
            case PostStatus.loading:
              return const Center(child: CircularProgressIndicator());

            case PostStatus.error:
              return ErrorView(
                message: provider.errorMessage ?? 'Something went wrong.',
                onRetry: provider.fetchPosts,
              );

            case PostStatus.empty:
              return const Text("Empty View");

            case PostStatus.success:
              return RefreshIndicator(
                onRefresh: provider.fetchPosts,
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: provider.posts.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final post = provider.posts[index];

                    return PostCard(
                      post: post,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PostDetailScreen(post: post),
                          ),
                        );
                      },
                    );
                  },
                ),
              );
          }
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPostScreen()),
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
