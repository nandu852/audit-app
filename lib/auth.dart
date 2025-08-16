import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'projects.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sign in')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: _email, decoration: const
          InputDecoration(labelText: 'Email')),
          TextField(controller: _password, decoration: const
          InputDecoration(labelText: 'Password'), obscureText: true),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: _busy ? null : () async {
              setState(() => _busy = true);
              try {
                await FirebaseAuth.instance.signInWithEmailAndPassword(
                    email: _email.text.trim(), password: _password.text.trim());
                if (!mounted) return;
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const ProjectsPage()));
              } catch (e) {
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
                Text('Sign in failed: $e')));
              } finally {
                if (mounted) setState(() => _busy = false);
              }
            },
            child: const Text('Sign in'),
          )
        ]),
      ),
    );

  }
}