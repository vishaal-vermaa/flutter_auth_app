import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/register_user.dart';
import 'features/auth/domain/usecases/login_user.dart';
import 'features/auth/domain/usecases/logout_user.dart';
import 'features/auth/domain/usecases/get_current_user.dart';
import 'features/auth/presentation/controllers/auth_controller.dart';
import 'my_app.dart'; // if you put MyApp in another file

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  final repository = AuthRepositoryImpl(AuthLocalDatasource());

  final controller = AuthController(
    registerUser: RegisterUser(repository),
    loginUser: LoginUser(repository),
    logoutUser: LogoutUser(repository),
    getCurrentUser: GetCurrentUser(repository),
  );

  runApp(MyApp(controller: controller));
}
