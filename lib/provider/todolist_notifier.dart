import 'package:app1/provider/todolist_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

// The Notifier class
class TodoListNotifier extends Notifier<List<Todolist>> {
  @override
  List<Todolist> build() {
    return []; // Initial state: an empty list
  }

  void addTodo(String title) {
    final newTodo = Todolist(id: const Uuid().v4(), title: title);
    state = [...state, newTodo];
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

  void removeTodo(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }
}

// The Provider that the UI will listen to
final todoListProvider = NotifierProvider<TodoListNotifier, List<Todolist>>(() {
  return TodoListNotifier();
});
