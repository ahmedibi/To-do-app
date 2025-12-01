import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_database/firebase_database.dart';
import '../../data/datasources/todo_remote_datasource.dart';
import '../../data/repositories/todo_repository_impl.dart';
import '../../domain/repositories/todo_repository.dart';
import '../../domain/usecases/todos/get_todos.dart';
import '../../domain/usecases/todos/add_todo.dart';
import '../../domain/usecases/todos/update_todo.dart';
import '../../domain/usecases/todos/delete_todo.dart';
import '../../domain/entities/todo.dart';
import '../../core/constants/todo_filter.dart';
import 'auth_providers.dart';

/// Firebase Realtime Database reference provider
final databaseRefProvider = Provider<DatabaseReference>((ref) {
  return FirebaseDatabase.instance.ref();
});

/// Todo Remote Data Source provider
final todoRemoteDataSourceProvider = Provider<TodoRemoteDataSource>((ref) {
  final db = ref.watch(databaseRefProvider);
  return TodoRemoteDataSourceImpl(db);
});

/// Todo Repository provider
final todoRepositoryProvider = Provider<TodoRepository>((ref) {
  return TodoRepositoryImpl(ref.watch(todoRemoteDataSourceProvider));
});

/// Use Cases providers
final getTodosProvider = Provider<GetTodos>((ref) {
  return GetTodos(ref.watch(todoRepositoryProvider));
});

final addTodoProvider = Provider<AddTodo>((ref) {
  return AddTodo(ref.watch(todoRepositoryProvider));
});

final updateTodoProvider = Provider<UpdateTodo>((ref) {
  return UpdateTodo(ref.watch(todoRepositoryProvider));
});

final deleteTodoProvider = Provider<DeleteTodo>((ref) {
  return DeleteTodo(ref.watch(todoRepositoryProvider));
});

/// Current User ID provider
final currentUserIdProvider = Provider<String?>((ref) {
  final authState = ref.watch(authStateProvider);
  return authState.value?.uid;
});

/// Todos Stream provider
final todosStreamProvider = StreamProvider<List<Todo>>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return Stream.value([]);

  final getTodos = ref.watch(getTodosProvider);
  return getTodos(userId); // getTodos يجب أن يرجع Stream<List<Todo>>
});

/// Todo Filter State Provider
final todoFilterProvider = StateProvider<TodoFilter>((ref) => TodoFilter.all);

/// Filtered Todos Stream Provider
final filteredTodosStreamProvider = StreamProvider<List<Todo>>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  final filter = ref.watch(todoFilterProvider);
  
  if (userId == null) return Stream.value([]);

  final getTodos = ref.watch(getTodosProvider);
  final todosStream = getTodos(userId);

  return todosStream.map((todos) {
    switch (filter) {
      case TodoFilter.all:
        return todos;
      case TodoFilter.completed:
        return todos.where((todo) => todo.isCompleted).toList();
      case TodoFilter.uncompleted:
        return todos.where((todo) => !todo.isCompleted).toList();
    }
  });
});
