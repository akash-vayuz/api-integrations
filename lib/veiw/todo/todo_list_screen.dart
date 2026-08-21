
import 'package:api_integrations/components/error_veiw.dart';
import 'package:api_integrations/provider/todo_provider.dart';
import 'package:api_integrations/veiw/todo/add_todo_screen.dart';
import 'package:api_integrations/veiw/todo/todo_details_screen.dart';
import 'package:api_integrations/veiw/todo/widget/todo_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() =>
      _TodoListScreenState();
}

class _TodoListScreenState
    extends State<TodoListScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TodoProvider>().fetchTodos();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todos'),
      ),

      body: Consumer<TodoProvider>(
        builder: (context, provider, child) {
          switch (provider.status) {
            case TodoStatus.initial:
            case TodoStatus.loading:
              return const Center(
                child: CircularProgressIndicator(),
              );

            case TodoStatus.error:
              return ErrorView(
                message: provider.errorMessage ??
                    'Unable to load todos.',
                onRetry: provider.fetchTodos,
              );

            case TodoStatus.empty:
              return const Center(
                child: Text('No todos found.'),
              );

            case TodoStatus.success:
              return RefreshIndicator(
                onRefresh: provider.fetchTodos,
                child: CustomScrollView(
                  physics:
                      const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: _TodoStats(
                        total: provider.todos.length,
                        completed:
                            provider.completedCount,
                        pending:
                            provider.pendingCount,
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: _TodoFilter(
                        selected: provider.filter,
                        onChanged:
                            provider.setFilter,
                      ),
                    ),

                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        16,
                        4,
                        16,
                        100,
                      ),
                      sliver: SliverList.builder(
                        itemCount:
                            provider.filteredTodos.length,
                        itemBuilder:
                            (context, index) {
                          final todo =
                              provider.filteredTodos[
                                  index];

                          return Padding(
                            padding:
                                const EdgeInsets.only(
                              bottom: 10,
                            ),
                            child: TodoCard(
                              todo: todo,
                              onChanged: (_) {
                                provider.toggleTodo(
                                  todo,
                                );
                              },
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        TodoDetailScreen(
                                      todo: todo,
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

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddTodoScreen(),
            ),
          );
        },
        icon: const Icon(
          Icons.add_task_rounded,
        ),
        label: const Text('Add Todo'),
      ),
    );
  }
}


class _TodoStats extends StatelessWidget {
  final int total;
  final int completed;
  final int pending;

  const _TodoStats({
    required this.total,
    required this.completed,
    required this.pending,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        16,
        16,
        8,
      ),
      child: Row(
        children: [
          Expanded(
            child: _StatCard(
              value: total.toString(),
              label: 'Total',
              color: Theme.of(context)
                  .colorScheme
                  .primary,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: _StatCard(
              value: completed.toString(),
              label: 'Completed',
              color: Colors.green,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: _StatCard(
              value: pending.toString(),
              label: 'Pending',
              color: Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}


class _TodoFilter extends StatelessWidget {
  final TodoFilter selected;
  final ValueChanged<TodoFilter> onChanged;

  const _TodoFilter({
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        8,
        16,
        12,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _FilterChip(
              label: 'All',
              selected:
                  selected == TodoFilter.all,
              onTap: () =>
                  onChanged(TodoFilter.all),
            ),
            const SizedBox(width: 8),
            _FilterChip(
              label: 'Pending',
              selected:
                  selected == TodoFilter.pending,
              onTap: () =>
                  onChanged(TodoFilter.pending),
            ),
            const SizedBox(width: 8),
            _FilterChip(
              label: 'Completed',
              selected:
                  selected == TodoFilter.completed,
              onTap: () =>
                  onChanged(TodoFilter.completed),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}
