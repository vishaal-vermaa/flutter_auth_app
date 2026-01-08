import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  Future<User?> call(String username, String password) {
    if (username.isEmpty || password.isEmpty) {
      throw Exception("Username and password required");
    }
    print('LoginUser called with username: $username and password: $password');
    return repository.login(username, password);

  }
}