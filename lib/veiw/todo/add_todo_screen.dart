
import 'package:api_integrations/modal/todo.dart';
import 'package:api_integrations/provider/todo_provider.dart';
import 'package:api_integrations/veiw/todo/widget/todo_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class AddTodoScreen extends StatefulWidget {
  const AddTodoScreen({super.key});

  @override
  State<AddTodoScreen> createState() =>
      _AddTodoScreenState();
}

class _AddTodoScreenState
    extends State<AddTodoScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _userIdController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _userIdController.dispose();

    super.dispose();
  }

  Future<void> _createTodo() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final todo = Todo(
      userId: int.parse(
        _userIdController.text.trim(),
      ),
      title: _titleController.text.trim(),
      completed: false,
    );

    final provider = context.read<TodoProvider>();

    final success =
        await provider.createTodo(todo);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Todo created successfully',
          ),
        ),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.errorMessage ??
                'Failed to create todo.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Todo'),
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
                      'Create a new task',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Add a task and assign it to a user.',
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

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed:
                            provider.isSubmitting
                                ? null
                                : _createTodo,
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
                                Icons.add_task_rounded,
                              ),
                        label: Text(
                          provider.isSubmitting
                              ? 'Creating...'
                              : 'Create Todo',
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
