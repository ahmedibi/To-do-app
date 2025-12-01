import '../../entities/todo.dart';
import '../../repositories/todo_repository.dart';

class GetTodos {
  final TodoRepository repository;

  GetTodos(this.repository);

  Stream<List<Todo>> call(String userId) {
    return repository.getTodos(userId);
  }
}




