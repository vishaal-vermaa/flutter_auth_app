import 'package:flutter/material.dart';
import 'features/auth/presentation/controllers/auth_controller.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/home_page.dart';

class MyApp extends StatefulWidget {
  final AuthController controller;

  const MyApp({super.key, required this.controller});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    widget.controller.loadSession();
    widget.controller.addListener(_onAuthChanged);
  }

  void _onAuthChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onAuthChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;

    if (controller.isLoading) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return MaterialApp(
      home: controller.currentUser == null
          ? LoginPage(controller: controller)
          : HomePage(controller: controller),
    );
  }
}
