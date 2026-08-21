
import 'package:api_integrations/core/theme/app_theme.dart';
import 'package:api_integrations/modal/todo.dart';
import 'package:flutter/material.dart';



class TodoCard extends StatelessWidget {
  final Todo todo;
  final VoidCallback onTap;
  final ValueChanged<bool?> onChanged;

  const TodoCard({
    super.key,
    required this.todo,
    required this.onTap,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final completed = todo.completed;

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          child: Row(
            children: [
              Checkbox(
                value: completed,
                onChanged: onChanged,
                activeColor: AppTheme.success,
              ),

              const SizedBox(width: 4),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      todo.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: completed
                            ? AppTheme.textMuted
                            : AppTheme.textPrimary,
                        decoration: completed
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Row(
                      children: [
                        _StatusBadge(
                          completed: completed,
                        ),

                        const SizedBox(width: 8),

                        Text(
                          'User #${todo.userId}',
                          style: const TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              const Icon(
                Icons.chevron_right_rounded,
                color: AppTheme.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool completed;

  const _StatusBadge({
    required this.completed,
  });

  @override
  Widget build(BuildContext context) {
    final color = completed
        ? AppTheme.success
        : AppTheme.warning;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        completed ? 'Completed' : 'Pending',
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
