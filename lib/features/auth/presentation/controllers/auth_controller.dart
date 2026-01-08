import 'package:flutter/material.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/register_user.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/logout_user.dart';
import '../../domain/usecases/get_current_user.dart';

class AuthController extends ChangeNotifier {
  final RegisterUser registerUser;
  final LogoutUser logoutUser;
  final LoginUser loginUser;
  final GetCurrentUser getCurrentUser;

  User? currentUser;
  bool isLoading = false;
  String? errorMessage;

  AuthController({
    required this.registerUser,
    required this.loginUser,
    required this.logoutUser,
    required this.getCurrentUser,
});

  /// Called when app starts
Future<void> loadSession() async {
  isLoading = true;
  notifyListeners();

  currentUser = await getCurrentUser();

  isLoading = false;
  notifyListeners();
}

// Register new user
Future<void> register(String username, String password) async {
  try {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    await registerUser(
      User(username: username, password: password),
    );

    // After registration, user is logged in
    currentUser = await getCurrentUser();

  } catch (e) {
    errorMessage = e.toString();
  } finally {
    isLoading = false;
    notifyListeners();
  }
}

// Login existing user
Future<void> login(String username, String password) async {
  try {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final user = await loginUser(username, password);

    if (user == null ) {
      errorMessage = "Invalid user or password";
      currentUser = null;
    } else {
      currentUser = user;
    }
  } catch (e) {
    errorMessage = e.toString();
  } finally {
    isLoading = false;
    notifyListeners();
  }
}

// Logout current user
Future<void> logout() async {
  await logoutUser();
  currentUser = null;
  notifyListeners();
}
}