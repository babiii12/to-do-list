import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/todo.dart';

class TodoNotifier extends Notifier<List<Todo>> {
  Todo? _lastDeleted;
  int _lastDeletedIndex = 0;

  @override
  List<Todo> build() => [];

  void addTodo(String title, String description, DateTime? dueDate) {
    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      dueDate: dueDate,
    );
    state = [todo, ...state];
  }

  void toggleTodo(String id) {
    state = [
      for (final todo in state)
        if (todo.id == id)
          todo.copyWith(isCompleted: !todo.isCompleted)
        else
          todo,
    ];
  }

  void editTodo(
    String id,
    String title,
    String description,
    DateTime? dueDate,
  ) {
    state = [
      for (final todo in state)
        if (todo.id == id)
          todo.copyWith(
            title: title,
            description: description,
            dueDate: dueDate,
            clearDueDate: dueDate == null,
          )
        else
          todo,
    ];
  }

  void deleteTodo(String id) {
    final index = state.indexWhere((todo) => todo.id == id);
    if (index == -1) return;
    _lastDeleted = state[index];
    _lastDeletedIndex = index;
    state = [
      for (final todo in state)
        if (todo.id != id) todo,
    ];
  }

  void undoDelete() {
    final todo = _lastDeleted;
    if (todo == null) return;
    final newList = [...state];
    final index = _lastDeletedIndex.clamp(0, newList.length).toInt();
    newList.insert(index, todo);
    state = newList;
    _lastDeleted = null;
  }
}

final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(
  TodoNotifier.new,
);
