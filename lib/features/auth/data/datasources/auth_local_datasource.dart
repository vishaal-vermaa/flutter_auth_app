import 'package:hive/hive.dart';
import '../models/user_model.dart';

class AuthLocalDatasource {
  static const String usersBox = "usersBox";
  static const String sessionBox = 'sessionBox';

  Future<Box> _openUsersBox() async => Hive.openBox(usersBox);
  Future<Box> _openSessionBox() async => Hive.openBox(sessionBox);

  // Save user (Register)
Future<void> saveUser(UserModel user) async {
  final box = await _openUsersBox();
  await box.put(user.username, user.toMap());
}

// Find user (Login)
Future<UserModel?> getUser(String username) async {
  final box = await _openUsersBox();
  final data = box.get(username);
  if (data == null) return null;
  return UserModel.fromMap(Map<String, dynamic>.from(data));
}

// Save logged-in user (Session)
Future<void> saveSession(UserModel user) async {
  final box = await _openSessionBox();
  await box.put('currentUser', user.toMap());
}

// Get current logged-in user
Future<UserModel?> getSessionUser() async {
  final box = await _openSessionBox();
  final data = box.get('currentUser');
  if (data == null) return null;
  return UserModel.fromMap(Map<String, dynamic>.from(data));
}

// Clear session (Logout)
Future<void> clearSession() async {
  final box = await _openSessionBox();
  await box.delete('currentUser');
}
}