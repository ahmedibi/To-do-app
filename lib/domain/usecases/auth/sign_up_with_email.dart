import '../../repositories/auth_repository.dart';

class SignUpWithEmail {
  final AuthRepository repository;

  SignUpWithEmail(this.repository);

  Future<void> call(String email, String password) async {
    await repository.signUpWithEmailAndPassword(email, password);
  }
}




