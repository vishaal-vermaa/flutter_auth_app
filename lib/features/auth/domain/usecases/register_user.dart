import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUser {
  final AuthRepository repository;

  RegisterUser(this.repository);

  Future<void> call(User user) {
    if (user.username.isEmpty || user.password.isEmpty) {
      throw Exception("Username and password cannot be empty");
    }
    return repository.register(user);

  }
}