import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:taskup/widgets/task_item.dart';

final _firebaseFireStore = FirebaseFirestore.instance;
final _firebaseAuth = FirebaseAuth.instance;

class TaskArea extends StatefulWidget {
  const TaskArea({super.key});

  @override
  State<TaskArea> createState() => _TaskAreaState();
}

class _TaskAreaState extends State<TaskArea> {
  final userId = _firebaseAuth.currentUser!.uid;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _firebaseFireStore
          .collection('users')
          .doc(userId)
          .collection('tasks')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Some error occurred...'));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(child: Text('No tasks found, create some tasks!'));
        }

        final tasks = snapshot.data!.docs;

        return 
           ListView.builder(
            shrinkWrap: false,
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final taskData = tasks[index].data();
              final taskId = tasks[index].id;
              return TaskItem(taskItem: taskData, id: taskId);
            },
          );
      },
    );
  }
}
