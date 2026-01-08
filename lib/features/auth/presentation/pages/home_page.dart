import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';

class HomePage extends StatelessWidget {
  final AuthController controller;

  const HomePage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final user = controller.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await controller.logout();
            },
          )
        ],
      ),
      body: Center(
        child: Text(
          "Welcome, ${user?.username ?? ''}!",
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
