import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'audit_log_page.dart';
import 'auth.dart';
import 'existing_project.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // Uses google-services.json on Android
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Projects',
      theme: ThemeData(useMaterial3: true),
      home:  Scaffold(
    appBar: AppBar(title: const Text('Dashboard')),
    drawer: Drawer(
    child: ListView(
    children: [
    ListTile(
    title: const Text('Projects'),
    onTap: () => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const ProjectListPage()),
    ),
    ),
    ListTile(
    title: const Text('Audit Logs'),
    onTap: () => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const AuditLogPage()),
    ),
    ),
    ],
    ),
    ),
    body: const ProjectListPage(),
    )
    );
  }
}
