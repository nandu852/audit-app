import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class EditProjectPage extends StatefulWidget {
  final String projectId;
  final Map<String, dynamic> data;
  const EditProjectPage({super.key, required this.projectId, required
  this.data});
  @override
  State<EditProjectPage> createState() => _EditProjectPageState();
}
class _EditProjectPageState extends State<EditProjectPage> {
  late final TextEditingController _company = TextEditingController(text:
  widget.data['company_name']);
  late final TextEditingController _req = TextEditingController(text:
  widget.data['requirements']);
  late final TextEditingController _spec = TextEditingController(text:
  widget.data['specifications']);
  final _remarks = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Edit Project')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
              TextField(controller: _company, decoration: const
              InputDecoration(labelText: 'Company Name')),
          TextField(controller: _req, maxLines: 6, decoration: const
          InputDecoration(labelText: 'Requirement(s)')),
          TextField(controller: _spec, maxLines: 6, decoration: const
          InputDecoration(labelText: 'Specification(s)')),
          TextField(controller: _remarks, decoration: const
          InputDecoration(labelText: 'Remarks (why changed?)')),
          const SizedBox(height: 12),
          FilledButton(
              onPressed: () async {
        final user = FirebaseAuth.instance.currentUser;
        if (user == null) return;
        final now = DateTime.now().toIso8601String();
        final before = widget.data;
        final after = {
        'company_name': _company.text,
        'requirements': _req.text,
        'specifications': _spec.text,
        };
// Save project update
        await
        FirebaseFirestore.instance.collection('projects').doc(widget.projectId).update({
        ...after,
        'updated_by': user.email,
        'updated_at': now,
        });
// Compute diff
        final changes = <String, dynamic>{};
        for (final k in after.keys) {
        if (after[k] != before[k]) {
        changes[k] = {'old': before[k], 'new': after[k]};
        }
        }
// Save log entry
        await FirebaseFirestore.instance.collection('logs').add({
        'project_id': widget.projectId,
        'action': 'update',
        'user_email': user.email,
        'timestamp': now,
        'summary': 'Project updated',
        'changes': changes,
        'remarks': _remarks.text,
        });
        if (!mounted) return;
        Navigator.pop(context);
        },
          child: const Text('Save'),
        )
        ]),
    ),
    );

  }
}