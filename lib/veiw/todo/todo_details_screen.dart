
import 'package:api_integrations/components/delete_confirmation_dialog.dart';
import 'package:api_integrations/core/theme/app_theme.dart';
import 'package:api_integrations/modal/todo.dart';
import 'package:api_integrations/provider/todo_provider.dart';
import 'package:api_integrations/veiw/todo/edit_todo_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class TodoDetailScreen extends StatelessWidget {
  final Todo todo;

  const TodoDetailScreen({
    super.key,
    required this.todo,
  });

  Future<void> _deleteTodo(
    BuildContext context,
  ) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (_) {
        return DeleteConfirmationDialog(
          title: 'Delete Todo?',
          message:
              'Are you sure you want to delete this task?',
        );
      },
    );

    if (shouldDelete != true || !context.mounted) {
      return;
    }

    final provider = context.read<TodoProvider>();

    final success =
        await provider.deleteTodo(todo.id!);

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Todo deleted successfully',
          ),
        ),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.errorMessage ??
                'Failed to delete todo.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final completed = todo.completed;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo Details'),
        actions: [
          // IconButton(
          //   tooltip: 'Edit todo',
          //   onPressed: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //         builder: (_) => EditTodoScreen(
          //           todo: todo,
          //         ),
          //       ),
          //     );
          //   },
          //   icon: const Icon(
          //     Icons.edit_outlined,
          //   ),
          // ),
          IconButton(
            tooltip: 'Delete todo',
            onPressed: () =>
                _deleteTodo(context),
            icon: const Icon(
              Icons.delete_outline_rounded,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: completed
                    ? AppTheme.success
                        .withValues(alpha: 0.08)
                    : AppTheme.warning
                        .withValues(alpha: 0.08),
                borderRadius:
                    BorderRadius.circular(20),
                border: Border.all(
                  color: completed
                      ? AppTheme.success
                          .withValues(alpha: 0.2)
                      : AppTheme.warning
                          .withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: completed
                          ? AppTheme.success
                          : AppTheme.warning,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      completed
                          ? Icons.check_rounded
                          : Icons.pending_actions_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    completed
                        ? 'Completed'
                        : 'Pending',
                    style: TextStyle(
                      color: completed
                          ? AppTheme.success
                          : AppTheme.warning,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    todo.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            _InfoCard(
              children: [
                _InfoRow(
                  icon: Icons.tag_rounded,
                  label: 'Todo ID',
                  value: '#${todo.id ?? '-'}',
                ),
                const Divider(height: 1),
                _InfoRow(
                  icon: Icons.person_outline_rounded,
                  label: 'User ID',
                  value: '#${todo.userId}',
                ),
                const Divider(height: 1),
                _InfoRow(
                  icon: Icons.flag_outlined,
                  label: 'Status',
                  value: completed
                      ? 'Completed'
                      : 'Pending',
                ),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          EditTodoScreen(
                        todo: todo,
                      ),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.edit_outlined,
                ),
                label: const Text('Edit Todo'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final List<Widget> children;

  const _InfoCard({
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.border,
        ),
      ),
      child: Column(
        children: children,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(
            icon,
            size: 19,
            color: AppTheme.textMuted,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: AppTheme.textMuted,
                fontSize: 13,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
