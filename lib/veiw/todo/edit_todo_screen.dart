
import 'package:api_integrations/modal/todo.dart';
import 'package:api_integrations/provider/todo_provider.dart';
import 'package:api_integrations/veiw/todo/widget/todo_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class EditTodoScreen extends StatefulWidget {
  final Todo todo;

  const EditTodoScreen({
    super.key,
    required this.todo,
  });

  @override
  State<EditTodoScreen> createState() =>
      _EditTodoScreenState();
}

class _EditTodoScreenState
    extends State<EditTodoScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _userIdController;

  bool _completed = false;

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(
      text: widget.todo.title,
    );

    _userIdController = TextEditingController(
      text: widget.todo.userId.toString(),
    );

    _completed = widget.todo.completed;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _userIdController.dispose();

    super.dispose();
  }

  Future<void> _updateTodo() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updatedTodo = Todo(
      id: widget.todo.id,
      userId: int.parse(
        _userIdController.text.trim(),
      ),
      title: _titleController.text.trim(),
      completed: _completed,
    );

    final provider = context.read<TodoProvider>();

    final success =
        await provider.updateTodo(updatedTodo);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Todo updated successfully',
          ),
        ),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.errorMessage ??
                'Failed to update todo.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Todo'),
      ),
      body: SafeArea(
        child: Consumer<TodoProvider>(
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
                      'Update task',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Modify the task information below.',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 28),

                    TodoForm(
                      titleController:
                          _titleController,
                      userIdController:
                          _userIdController,
                    ),

                    const SizedBox(height: 20),

                    SwitchListTile(
                      contentPadding:
                          const EdgeInsets.symmetric(
                        horizontal: 4,
                      ),
                      title: const Text(
                        'Completed',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        _completed
                            ? 'This task is completed'
                            : 'This task is still pending',
                      ),
                      value: _completed,
                      onChanged: (value) {
                        setState(() {
                          _completed = value;
                        });
                      },
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed:
                            provider.isSubmitting
                                ? null
                                : _updateTodo,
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
                              : 'Update Todo',
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed:
                            provider.isSubmitting
                                ? null
                                : () =>
                                    Navigator.pop(context),
                        child: const Text('Cancel'),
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
