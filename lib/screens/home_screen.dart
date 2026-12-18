import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/todo.dart';
import '../providers/theme_provider.dart';
import '../providers/todo_provider.dart';
import '../utils/format_date.dart';
import '../widgets/todo_form_sheet.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _openSheet(BuildContext context, {Todo? todo}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.9,
        child: TodoFormSheet(todo: todo),
      ),
    );
  }

  bool _isOverdue(Todo todo) {
    final due = todo.dueDate;
    if (due == null || todo.isCompleted) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return due.isBefore(today);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todoProvider);
    final themeMode = ref.watch(themeModeProvider);
    final doneCount = todos.where((t) => t.isCompleted).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My To-Dos'),
        actions: [
          IconButton(
            icon: Icon(
              themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '$doneCount of ${todos.length} done',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
          Expanded(
            child: todos.isEmpty
                ? const Center(child: Text('No to-dos yet. Tap + to add one.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];
                      return Dismissible(
                        key: ValueKey(todo.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) {
                          ref.read(todoProvider.notifier).deleteTodo(todo.id);
                          ScaffoldMessenger.of(context)
                            ..clearSnackBars()
                            ..showSnackBar(
                              SnackBar(
                                content: Text('"${todo.title}" deleted'),
                                action: SnackBarAction(
                                  label: 'Undo',
                                  onPressed: () => ref
                                      .read(todoProvider.notifier)
                                      .undoDelete(),
                                ),
                              ),
                            );
                        },
                        child: Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          child: ListTile(
                            leading: Checkbox(
                              value: todo.isCompleted,
                              onChanged: (_) => ref
                                  .read(todoProvider.notifier)
                                  .toggleTodo(todo.id),
                            ),
                            title: AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 300),
                              style:
                                  (Theme.of(context).textTheme.bodyLarge ??
                                          const TextStyle())
                                      .copyWith(
                                        decoration: todo.isCompleted
                                            ? TextDecoration.lineThrough
                                            : null,
                                        color: todo.isCompleted
                                            ? Theme.of(context).disabledColor
                                            : null,
                                      ),
                              child: Text(todo.title),
                            ),
                            subtitle: todo.dueDate == null
                                ? null
                                : Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_today,
                                        size: 14,
                                        color: _isOverdue(todo)
                                            ? Colors.red
                                            : null,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        formatDate(todo.dueDate!),
                                        style: TextStyle(
                                          color: _isOverdue(todo)
                                              ? Colors.red
                                              : null,
                                        ),
                                      ),
                                    ],
                                  ),
                            trailing: IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () => _openSheet(context, todo: todo),
                            ),
                            onTap: () => context.push('/details/${todo.id}'),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
