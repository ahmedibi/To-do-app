import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/todo_remote_datasource.dart';
import '../models/todo_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoRemoteDataSource remoteDataSource;

  TodoRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<Todo>> getTodos(String userId) {
    return remoteDataSource.getTodos(userId);
  }

  @override
  Future<void> addTodo(String userId, Todo todo) async {
    final todoModel = TodoModel.fromEntity(todo);
    await remoteDataSource.addTodo(userId, todoModel);
  }

  @override
  Future<void> updateTodo(String userId, Todo todo) async {
    final todoModel = TodoModel.fromEntity(todo);
    await remoteDataSource.updateTodo(userId, todoModel);
  }

  @override
  Future<void> deleteTodo(String userId, String todoId) async {
    await remoteDataSource.deleteTodo(userId, todoId);
  }
}




