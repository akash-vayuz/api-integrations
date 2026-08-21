
import 'package:api_integrations/modal/comment.dart';
import 'package:api_integrations/provider/comment_provider.dart';
import 'package:api_integrations/veiw/comments/widget/comment_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class EditCommentScreen extends StatefulWidget {
  final Comment comment;

  const EditCommentScreen({
    super.key,
    required this.comment,
  });

  @override
  State<EditCommentScreen> createState() =>
      _EditCommentScreenState();
}

class _EditCommentScreenState
    extends State<EditCommentScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _postIdController;
  late final TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(
      text: widget.comment.name,
    );

    _emailController = TextEditingController(
      text: widget.comment.email,
    );

    _postIdController = TextEditingController(
      text: widget.comment.postId.toString(),
    );

    _bodyController = TextEditingController(
      text: widget.comment.body,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _postIdController.dispose();
    _bodyController.dispose();

    super.dispose();
  }

  Future<void> _updateComment() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final comment = Comment(
      id: widget.comment.id,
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
        await provider.updateComment(comment);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Comment updated successfully',
          ),
        ),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.errorMessage ??
                'Failed to update comment.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Comment'),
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
                      'Edit comment',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Update the comment information.',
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
                                : _updateComment,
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
                                Icons.save_outlined,
                              ),
                        label: Text(
                          provider.isSubmitting
                              ? 'Updating...'
                              : 'Update Comment',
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
