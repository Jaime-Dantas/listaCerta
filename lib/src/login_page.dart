import 'package:flutter/material.dart';
import 'auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _auth = AuthService();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _loading = false;

  Future<void> _run(Future<void> Function() fn) async {
    setState(() => _loading = true);
    try {
      await fn();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista Certa - Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: _pass, decoration: const InputDecoration(labelText: 'Senha'), obscureText: true),
            const SizedBox(height: 16),
            if (_loading) const CircularProgressIndicator() else ...[
              ElevatedButton(
                onPressed: () => _run(() async {
                  await _auth.signInEmail(_email.text.trim(), _pass.text);
                }),
                child: const Text('Entrar (Email/Senha)'),
              ),
              ElevatedButton(
                onPressed: () => _run(() async {
                  await _auth.signUpEmail(_email.text.trim(), _pass.text);
                }),
                child: const Text('Cadastrar (Email/Senha)'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => _run(() async {
                  await _auth.signInWithGoogle();
                }),
                child: const Text('Entrar com Google'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
