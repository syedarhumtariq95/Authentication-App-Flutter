import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:authentication/src/models/user_model.dart';
import 'package:authentication/src/configs/bloc/auth/auth_bloc.dart';
import 'package:authentication/src/configs/bloc/auth/auth_event.dart';

class HomeScreen extends StatelessWidget {
  final AppUser user;
  const HomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthBloc>().add(LogoutEvent());
              Navigator.pushReplacementNamed(context, "/login");
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome 👋",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade800)),
            const SizedBox(height: 20),
            Text("Name: ${user.name}", style: const TextStyle(fontSize: 18)),
            Text("Email: ${user.email}", style: const TextStyle(fontSize: 18)),
            Text("Age: ${user.age}", style: const TextStyle(fontSize: 18)),
            Text("Gender: ${user.gender}", style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
