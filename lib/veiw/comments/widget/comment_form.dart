
import 'package:flutter/material.dart';

class CommentForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController bodyController;
  final TextEditingController postIdController;

  const CommentForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.bodyController,
    required this.postIdController,
  });

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }

    if (value.trim().length < 2) {
      return 'Enter a valid name';
    }

    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }

    return null;
  }

  String? _validateBody(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Comment is required';
    }

    if (value.trim().length < 5) {
      return 'Comment must be at least 5 characters';
    }

    return null;
  }

  String? _validatePostId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Post ID is required';
    }

    final id = int.tryParse(value.trim());

    if (id == null || id <= 0) {
      return 'Enter a valid Post ID';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: nameController,
          textCapitalization:
              TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Name',
            hintText: 'Enter your name',
            prefixIcon: Icon(
              Icons.person_outline_rounded,
            ),
          ),
          validator: _validateName,
        ),

        const SizedBox(height: 18),

        TextFormField(
          controller: emailController,
          keyboardType:
              TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email',
            hintText: 'example@email.com',
            prefixIcon: Icon(
              Icons.email_outlined,
            ),
          ),
          validator: _validateEmail,
        ),

        const SizedBox(height: 18),

        TextFormField(
          controller: postIdController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Post ID',
            hintText: 'e.g. 1',
            prefixIcon: Icon(
              Icons.article_outlined,
            ),
          ),
          validator: _validatePostId,
        ),

        const SizedBox(height: 18),

        TextFormField(
          controller: bodyController,
          textCapitalization:
              TextCapitalization.sentences,
          minLines: 5,
          maxLines: 8,
          decoration: const InputDecoration(
            labelText: 'Comment',
            hintText:
                'Write your comment...',
            alignLabelWithHint: true,
            prefixIcon: Padding(
              padding: EdgeInsets.only(bottom: 90),
              child: Icon(
                Icons.chat_bubble_outline_rounded,
              ),
            ),
          ),
          validator: _validateBody,
        ),
      ],
    );
  }
}
