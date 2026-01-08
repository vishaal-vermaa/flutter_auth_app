import '../../domain/entities/user.dart';

class UserModel {
  final String username;
  final String password;

  UserModel({
    required this.username,
    required this.password,
});

  // Convert Domain to Model
factory UserModel.fromEntity(User user) {
  return UserModel(
      username: user.username,
      password: user.password
  );
}

// Convert Model to Domain
User toEntity() {
  return User(
    username: username,
    password: password
  );
}

// Convert Model to Map ( for Hive )
Map<String, dynamic> toMap() => {
  'username': username,
  'password': password
};

// Convert Map to Model ( for Hive )
factory UserModel.fromMap(Map map) {
  return UserModel(
      username: map['username'],
      password: map['password']
  );
}
}