import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/user_model.dart';
import 'package:auth_app/core/utils/password_hasher.dart';


class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDatasource local;

  AuthRepositoryImpl(this.local);

  @override
  Future<void> register(User user) async {
    // 🔐 Hash password before saving
    final hashedPassword = PasswordHasher.hash(user.password);


    final model = UserModel(
        username: user.username,
        password: hashedPassword,
    );

    // Save user in DB
    await local.saveUser(model);

    // Also set session after registration
    await local.saveSession(model);
  }

  @override
  Future<User?> login(String username, String password) async {

    final userModel = await local.getUser(username);

    print("Trying login for: $username");
    print("Found user: ${userModel != null}");

    if (userModel == null) return null;

    // 🔐 Hash entered password
    final hashedInput = PasswordHasher.hash(password);

    // Compare hases
    if (userModel.password != hashedInput) {
      return null;
    }

    // Save session
    await local.saveSession(userModel);

    return userModel.toEntity();
  }

  @override
  Future<void> logout() async {
    await local.clearSession();
  }

  @override
  Future<User?> getCurrentUser() async {
    final userModel = await local.getSessionUser();
    if (userModel == null) return null;
    return userModel.toEntity();
  }
}