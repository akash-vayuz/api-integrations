
import 'package:flutter/material.dart';

class PostForm extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController bodyController;

  const PostForm({
    super.key,
    required this.titleController,
    required this.bodyController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Title',
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: titleController,
          textInputAction: TextInputAction.next,
          maxLength: 100,
          decoration: const InputDecoration(
            hintText: 'Enter post title',
            prefixIcon: Icon(
              Icons.title_rounded,
            ),
          ),
          validator: (value) {
            final title = value?.trim() ?? '';

            if (title.isEmpty) {
              return 'Title is required';
            }

            if (title.length < 3) {
              return 'Title must be at least 3 characters';
            }

            return null;
          },
        ),

        const SizedBox(height: 20),

        Text(
          'Content',
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: bodyController,
          minLines: 6,
          maxLines: 10,
          maxLength: 1000,
          textInputAction: TextInputAction.newline,
          decoration: const InputDecoration(
            hintText: 'Enter post content',
            prefixIcon: Padding(
              padding: EdgeInsets.only(
                bottom: 110,
              ),
              child: Icon(
                Icons.notes_rounded,
              ),
            ),
            alignLabelWithHint: true,
          ),
          validator: (value) {
            final body = value?.trim() ?? '';

            if (body.isEmpty) {
              return 'Content is required';
            }

            if (body.length < 10) {
              return 'Content must be at least 10 characters';
            }

            return null;
          },
        ),
      ],
    );
  }
}
