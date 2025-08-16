import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'existing_project.dart';
import 'add_project.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Projects')),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          FilledButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder:
                (_) => const AddProjectPage())),
            child: const Text('Add Project'),
          ),
          const SizedBox(height: 8),
          FilledButton.tonal(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder:
                (_) => const ProjectListPage())),
            child: const Text('Existing Projects'),
          ),
        ]),
      ),
    );
  }
}