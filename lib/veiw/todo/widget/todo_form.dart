
import 'package:flutter/material.dart';

class TodoForm extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController userIdController;

  const TodoForm({
    super.key,
    required this.titleController,
    required this.userIdController,
  });

  String? _validateTitle(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Todo title is required';
    }

    if (value.trim().length < 3) {
      return 'Title must be at least 3 characters';
    }

    return null;
  }

  String? _validateUserId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'User ID is required';
    }

    final id = int.tryParse(value.trim());

    if (id == null || id <= 0) {
      return 'Enter a valid user ID';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: titleController,
          textCapitalization:
              TextCapitalization.sentences,
          // maxLines: 2,
          // minLines: 2,
          decoration: const InputDecoration(
            labelText: 'Todo Title',
            hintText:
                'Enter what needs to be done...',
            alignLabelWithHint: true,
            prefixIcon: Padding(
              padding: EdgeInsets.only(bottom: 0),
              child: Icon(
                Icons.task_alt_rounded,
              ),
            ),
          ),
          validator: _validateTitle,
        ),

        const SizedBox(height: 20),

        TextFormField(
          controller: userIdController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'User ID',
            hintText: 'e.g. 1',
            prefixIcon: Icon(
              Icons.person_outline_rounded,
            ),
          ),
          validator: _validateUserId,
        ),
      ],
    );
  }
}
