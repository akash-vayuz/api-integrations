
import 'package:api_integrations/modal/comment.dart';
import 'package:api_integrations/provider/comment_provider.dart';
import 'package:api_integrations/veiw/comments/widget/comment_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class AddCommentScreen extends StatefulWidget {
  const AddCommentScreen({super.key});

  @override
  State<AddCommentScreen> createState() =>
      _AddCommentScreenState();
}

class _AddCommentScreenState
    extends State<AddCommentScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _postIdController = TextEditingController();
  final _bodyController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _postIdController.dispose();
    _bodyController.dispose();

    super.dispose();
  }

  Future<void> _createComment() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final comment = Comment(
      postId: int.parse(
        _postIdController.text.trim(),
      ),
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      body: _bodyController.text.trim(),
    );

    final provider =
        context.read<CommentProvider>();

    final success =
        await provider.createComment(comment);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Comment created successfully',
          ),
        ),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.errorMessage ??
                'Failed to create comment.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Comment'),
      ),
      body: SafeArea(
        child: Consumer<CommentProvider>(
          builder: (context, provider, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Create a comment',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Add a comment to a post.',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 28),

                    CommentForm(
                      nameController:
                          _nameController,
                      emailController:
                          _emailController,
                      postIdController:
                          _postIdController,
                      bodyController:
                          _bodyController,
                    ),

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed:
                            provider.isSubmitting
                                ? null
                                : _createComment,
                        icon: provider.isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons
                                    .add_comment_rounded,
                              ),
                        label: Text(
                          provider.isSubmitting
                              ? 'Creating...'
                              : 'Create Comment',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
