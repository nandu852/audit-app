import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class ProjectDetailsPage extends StatefulWidget {
  final String projectId;
  const ProjectDetailsPage({super.key, required this.projectId});

  @override
  State<ProjectDetailsPage> createState() => _ProjectDetailsPageState();
}

class _ProjectDetailsPageState extends State<ProjectDetailsPage> {
  Future<void> _uploadAttachment() async {
    final result = await FilePicker.platform.pickFiles();
    if (result == null) return;

    final file = File(result.files.single.path!);
    final filename = result.files.single.name;
    final size = result.files.single.size;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final ref = FirebaseStorage.instance.ref('attachments/${widget.projectId}/$filename');
    await ref.putFile(file);
    final url = await ref.getDownloadURL();

    final now = DateTime.now().toIso8601String();

    // Log the upload
    await FirebaseFirestore.instance.collection('logs').add({
      'project_id': widget.projectId,
      'action': 'upload_attachment',
      'user_email': user.email,
      'timestamp': now,
      'summary': 'Attachment uploaded',
      'attachments': {
        'filename': filename,
        'size': size,
        'url': url,
      },
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Project Details')),
      body: Column(children: [
        ElevatedButton(onPressed: _uploadAttachment, child: const Text('Upload Attachment')),
        const Divider(),
        Expanded(
          child: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection('logs')
                .where('project_id', isEqualTo: widget.projectId)
                .orderBy('timestamp', descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const CircularProgressIndicator();
              final docs = snapshot.data!.docs;
              return ListView.builder(
                itemCount: docs.length,
                itemBuilder: (context, i) {
                  final log = docs[i].data();
                  return ListTile(
                    title: Text("${log['action']} by ${log['user_email']}`"),
                    subtitle: Text(log['timestamp']),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Log Details'),
                          content: Text(log.toString()),
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ]),
    );
  }
}