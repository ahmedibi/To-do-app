import '../../repositories/todo_repository.dart';

class DeleteTodo {
  final TodoRepository repository;

  DeleteTodo(this.repository);

  Future<void> call(String userId, String todoId) async {
    await repository.deleteTodo(userId, todoId);
  }
}




