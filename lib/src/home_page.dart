import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'auth_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final auth = AuthService();

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Logado como: ${user?.email ?? user?.displayName ?? 'sem nome'}'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async => auth.signOut(),
              child: const Text('Sair'),
            ),
          ],
        ),
      ),
    );
  }
}
