import '../../repositories/auth_repository.dart';

class SignInWithEmail {
  final AuthRepository repository;

  SignInWithEmail(this.repository);

  Future<void> call(String email, String password) async {
    await repository.signInWithEmailAndPassword(email, password);
  }
}




