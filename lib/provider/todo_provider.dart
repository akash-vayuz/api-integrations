
import 'package:api_integrations/core/network/api_exception.dart';
import 'package:api_integrations/modal/todo.dart';
import 'package:api_integrations/services/todo_services.dart';
import 'package:flutter/foundation.dart';



enum TodoStatus {
  initial,
  loading,
  success,
  empty,
  error,
}

enum TodoFilter {
  all,
  pending,
  completed,
}

class TodoProvider extends ChangeNotifier {
  final TodoService _service;

  TodoProvider(this._service);

  List<Todo> _todos = [];

  TodoStatus _status = TodoStatus.initial;

  TodoFilter _filter = TodoFilter.all;

  String? _errorMessage;

  bool _isSubmitting = false;
  bool _isDeleting = false;

  List<Todo> get todos => List.unmodifiable(_todos);

  TodoStatus get status => _status;

  TodoFilter get filter => _filter;

  String? get errorMessage => _errorMessage;

  bool get isSubmitting => _isSubmitting;

  bool get isDeleting => _isDeleting;

  List<Todo> get filteredTodos {
    switch (_filter) {
      case TodoFilter.all:
        return todos;

      case TodoFilter.pending:
        return _todos
            .where((todo) => !todo.completed)
            .toList();

      case TodoFilter.completed:
        return _todos
            .where((todo) => todo.completed)
            .toList();
    }
  }

  int get completedCount =>
      _todos.where((todo) => todo.completed).length;

  int get pendingCount =>
      _todos.where((todo) => !todo.completed).length;

  void setFilter(TodoFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  Future<void> fetchTodos() async {
    _status = TodoStatus.loading;
    _errorMessage = null;

    notifyListeners();

    try {
      final todos = await _service.getTodos();

      _todos = todos;

      _status = _todos.isEmpty
          ? TodoStatus.empty
          : TodoStatus.success;
    } on ApiException catch (e) {
      _status = TodoStatus.error;
      _errorMessage = e.message;
    } catch (_) {
      _status = TodoStatus.error;
      _errorMessage = 'Unable to load todos.';
    }

    notifyListeners();
  }

  Future<bool> createTodo(Todo todo) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final createdTodo =
          await _service.createTodo(todo);

      _todos.insert(0, createdTodo);

      _isSubmitting = false;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isSubmitting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (_) {
      _isSubmitting = false;
      _errorMessage = 'Failed to create todo.';

      notifyListeners();

      return false;
    }
  }

  Future<bool> updateTodo(Todo todo) async {
    _isSubmitting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      final updatedTodo =
          await _service.updateTodo(todo);

      final index = _todos.indexWhere(
        (item) => item.id == todo.id,
      );

      if (index != -1) {
        _todos[index] = updatedTodo;
      }

      _isSubmitting = false;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isSubmitting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (_) {
      _isSubmitting = false;
      _errorMessage = 'Failed to update todo.';

      notifyListeners();

      return false;
    }
  }

  Future<bool> toggleTodo(Todo todo) async {
    final updatedTodo = Todo(
      id: todo.id,
      userId: todo.userId,
      title: todo.title,
      completed: !todo.completed,
    );

    return updateTodo(updatedTodo);
  }

  Future<bool> deleteTodo(int id) async {
    _isDeleting = true;
    _errorMessage = null;

    notifyListeners();

    try {
      await _service.deleteTodo(id);

      _todos.removeWhere(
        (todo) => todo.id == id,
      );

      _isDeleting = false;

      _status = _todos.isEmpty
          ? TodoStatus.empty
          : TodoStatus.success;

      notifyListeners();

      return true;
    } on ApiException catch (e) {
      _isDeleting = false;
      _errorMessage = e.message;

      notifyListeners();

      return false;
    } catch (_) {
      _isDeleting = false;
      _errorMessage = 'Failed to delete todo.';

      notifyListeners();

      return false;
    }
  }
}
