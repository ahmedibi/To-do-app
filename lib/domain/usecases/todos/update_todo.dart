import '../../entities/todo.dart';
import '../../repositories/todo_repository.dart';

class UpdateTodo {
  final TodoRepository repository;

  UpdateTodo(this.repository);

  Future<void> call(String userId, Todo todo) async {
    await repository.updateTodo(userId, todo);
  }
}




