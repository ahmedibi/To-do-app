import 'package:firebase_database/firebase_database.dart';
import '../models/todo_model.dart';

abstract class TodoRemoteDataSource {
  Stream<List<TodoModel>> getTodos(String userId);
  Future<void> addTodo(String userId, TodoModel todo);
  Future<void> updateTodo(String userId, TodoModel todo);
  Future<void> deleteTodo(String userId, String todoId);
}

class TodoRemoteDataSourceImpl implements TodoRemoteDataSource {
  final DatabaseReference db;

  TodoRemoteDataSourceImpl(this.db);

  @override
  Stream<List<TodoModel>> getTodos(String userId) {
    final todosRef = db.child('users/$userId/todos');

    return todosRef.onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;

      if (data == null) return [];

      return data.entries.map((e) {
        final todoMap = e.value as Map<dynamic, dynamic>;
        return TodoModel.fromJson(e.key, todoMap);
      }).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    });
  }

  @override
  Future<void> addTodo(String userId, TodoModel todo) async {
    final todosRef = db.child('users/$userId/todos');
    final newRef = todosRef.push(); //
    await newRef.set(todo.toJson());
  }

  @override
  Future<void> updateTodo(String userId, TodoModel todo) async {
    final todoRef = db.child('users/$userId/todos/${todo.id}');
    await todoRef.update(todo.toJson());
  }

  @override
  Future<void> deleteTodo(String userId, String todoId) async {
    final todoRef = db.child('users/$userId/todos/$todoId');
    await todoRef.remove();
  }
}



