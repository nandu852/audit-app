import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class AddProjectPage extends StatefulWidget {
  const AddProjectPage({super.key});
  @override
  State<AddProjectPage> createState() => _AddProjectPageState();
}

class _AddProjectPageState extends State<AddProjectPage> {
  final _company = TextEditingController();
  final _req = TextEditingController();
  final _spec = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Add Project')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            TextField(controller: _company, decoration: const
            InputDecoration(labelText: 'Company Name')),
            TextField(controller: _req, maxLines: 6, decoration: const
            InputDecoration(labelText: 'Requirement(s)')),
            TextField(controller: _spec, maxLines: 6, decoration: const
            InputDecoration(labelText: 'Specification(s)')),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () async {
                final user = FirebaseAuth.instance.currentUser; if (user == null)
                  return;
                final now = DateTime.now().toIso8601String();
                final doc = await
                FirebaseFirestore.instance.collection('projects').add({
                  'company_name': _company.text,
                  'requirements': _req.text,
                  'specifications': _spec.text,
                  'created_by': user.email,
                  'created_at': now,
                  'updated_by': user.email,
                  'updated_at': now,
                });
                await FirebaseFirestore.instance.collection('logs').add({
                  'project_id': doc.id,
                  'action': 'create',
                  'user_email': user.email,
                  'timestamp': now,
                  'summary': 'Project created',
                });
                if (!mounted) return; Navigator.pop(context);
              },
              child: const Text('Submit'),
            )
          ]),
        ),

    );
  }
}