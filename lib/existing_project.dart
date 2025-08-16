import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// These two files should exist (from steps 9 & 10). If not yet, create stubs temporarily.
import 'edit_project_page.dart';
import 'project_details.dart';

class ProjectListPage extends StatelessWidget {
  const ProjectListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Existing Projects')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('projects')
            .orderBy('updated_at', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(child: Text('No projects yet'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data();

              return ListTile(
                title: Text(data['company_name'] ?? '—'),
                subtitle: Text(
                  'Last modified ${data['updated_at'] ?? ''} by ${data['updated_by'] ?? ''}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProjectDetailsPage(projectId: doc.id),
                          ),
                        );
                      },
                      child: const Text('View'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.tonal(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditProjectPage(projectId: doc.id, data: data),
                          ),
                        );
                      },
                      child: const Text('Edit'),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
