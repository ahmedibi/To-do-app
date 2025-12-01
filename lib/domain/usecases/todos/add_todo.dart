import '../../entities/todo.dart';
import '../../repositories/todo_repository.dart';

class AddTodo {
  final TodoRepository repository;

  AddTodo(this.repository);

  Future<void> call(String userId, Todo todo) async {
    await repository.addTodo(userId, todo);
  }
}




