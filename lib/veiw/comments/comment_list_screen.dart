
import 'package:api_integrations/components/error_veiw.dart';
import 'package:api_integrations/modal/comment.dart';
import 'package:api_integrations/provider/comment_provider.dart';
import 'package:api_integrations/veiw/comments/add_comment_screen.dart';
import 'package:api_integrations/veiw/comments/comment_details_screen.dart';
import 'package:api_integrations/veiw/comments/widget/comment_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class CommentListScreen extends StatefulWidget {
  const CommentListScreen({super.key});

  @override
  State<CommentListScreen> createState() =>
      _CommentListScreenState();
}

class _CommentListScreenState
    extends State<CommentListScreen> {
  final _searchController = TextEditingController();

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    _searchController.addListener(() {
      setState(() {
        _searchQuery =
            _searchController.text.trim().toLowerCase();
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CommentProvider>().fetchComments();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comments'),
      ),

      body: Consumer<CommentProvider>(
        builder: (context, provider, child) {
          switch (provider.status) {
            case CommentStatus.initial:
            case CommentStatus.loading:
              return const Center(
                child: CircularProgressIndicator(),
              );

            case CommentStatus.error:
              return ErrorView(
                message: provider.errorMessage ??
                    'Unable to load comments.',
                onRetry: provider.fetchComments,
              );

            case CommentStatus.empty:
              return const Center(
                child: Text('No comments found.'),
              );

            case CommentStatus.success:
              final comments = provider.comments
                  .where(_matchesSearch)
                  .toList();

              return RefreshIndicator(
                onRefresh: provider.fetchComments,
                child: CustomScrollView(
                  physics:
                      const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    // SliverToBoxAdapter(
                    //   child: Padding(
                    //     padding:
                    //         const EdgeInsets.fromLTRB(
                    //       16,
                    //       16,
                    //       16,
                    //       8,
                    //     ),
                    //     child: TextField(
                    //       controller: _searchController,
                    //       decoration:
                    //           InputDecoration(
                    //         hintText:
                    //             'Search comments...',
                    //         prefixIcon: const Icon(
                    //           Icons.search_rounded,
                    //         ),
                    //         suffixIcon:
                    //             _searchQuery.isNotEmpty
                    //                 ? IconButton(
                    //                     onPressed: () {
                    //                       _searchController
                    //                           .clear();
                    //                     },
                    //                     icon: const Icon(
                    //                       Icons
                    //                           .close_rounded,
                    //                     ),
                    //                   )
                    //                 : null,
                    //       ),
                    //     ),
                    //   ),
                    // ),

                    // SliverToBoxAdapter(
                    //   child: Padding(
                    //     padding:
                    //         const EdgeInsets.fromLTRB(
                    //       16,
                    //       8,
                    //       16,
                    //       12,
                    //     ),
                    //     child: Text(
                    //       '${comments.length} comments',
                    //       style: const TextStyle(
                    //         color: Colors.grey,
                    //         fontSize: 13,
                    //         fontWeight: FontWeight.w600,
                    //       ),
                    //     ),
                    //   ),
                    // ),

                    if (comments.isEmpty)
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Text(
                            'No matching comments found.',
                          ),
                        ),
                      )
                    else
                      SliverPadding(
                        padding:
                            const EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          100,
                        ),
                        sliver: SliverList.builder(
                          itemCount: comments.length,
                          itemBuilder:
                              (context, index) {
                            final comment =
                                comments[index];

                            return Padding(
                              padding:
                                  const EdgeInsets.only(
                                bottom: 10,
                              ),
                              child: CommentCard(
                                comment: comment,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          CommentDetailScreen(
                                        comment: comment,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              );
          }
        },
      ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddCommentScreen(),
            ),
          );
        },
        icon: const Icon(
          Icons.add_comment_rounded,
        ),
        label: const Text('Add Comment'),
      ),
    );
  }

  bool _matchesSearch(Comment comment) {
    if (_searchQuery.isEmpty) {
      return true;
    }

    return comment.name
            .toString()
            .toLowerCase()
            .contains(_searchQuery) ||
        comment.email
            .toString()
            .toLowerCase()
            .contains(_searchQuery) ||
        comment.body
            .toString()
            .toLowerCase()
            .contains(_searchQuery) ||
        comment.postId
            .toString()
            .contains(_searchQuery);
  }
}

