import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:taskup/models/task_model.dart';

final _firebaseAuth = FirebaseAuth.instance;
final _firebaseFireStore = FirebaseFirestore.instance;

class CreateTask extends StatefulWidget {
  const CreateTask({super.key});

  @override
  State<CreateTask> createState() => _CreateTaskState();
}

class _CreateTaskState extends State<CreateTask> {
  final _formKey = GlobalKey<FormState>();
  String _enterredTitle = "";
  Progress _currentProgress = Progress.TODO;
  Dificulty _dificulty = Dificulty.EASY;
  String _description = "";

  void _submitform() async {
    final isValid = _formKey.currentState!.validate();

    if (!isValid) {
      return;
    }

    _formKey.currentState!.save();

    final userId = _firebaseAuth.currentUser!.uid;

    final timestamp = Timestamp.now();

    final docRef = await _firebaseFireStore
        .collection('users')
        .doc(userId)
        .collection('tasks')
        .add({
          'userId': userId,
          'progress': _currentProgress.name,
          'dificulty': _dificulty.name,
          'title': _enterredTitle,
          'description': _description,
          'createdAt': timestamp,
        });

    final task = TaskModel(
      userId: userId,
      progress: _currentProgress,
      dificulty: _dificulty,
      title: _enterredTitle,
      description: _description,
      id: docRef.id,
      timestamp: timestamp,
    );

  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("New Task"),
      content: SizedBox(
        width: 400,
        height: 400,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                decoration: InputDecoration(label: Text("Title")),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter a title for your task";
                  }

                  return null;
                },

                onSaved: (newValue) {
                  _enterredTitle = newValue!;
                },
              ),

              TextFormField(
                decoration: InputDecoration(label: Text("Description")),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter a description for your task";
                  }

                  return null;
                },

                onSaved: (newValue) {
                  _description = newValue!;
                },
              ),

              SizedBox(
                height: 20,
              ),

              DropdownButtonFormField(
                initialValue: _currentProgress,
                decoration: InputDecoration(
                  labelText: "Progress",
                  border: OutlineInputBorder(),
                ),

                items: [
                  DropdownMenuItem(
                    value: Progress.TODO,
                    child: Text("TODO"),
                  ),
                  DropdownMenuItem(
                    value: Progress.STARTED,
                    child: Text("STARTED"),
                  ),
                  DropdownMenuItem(
                    value: Progress.DONE,
                    child: Text("DONE"),
                  ),
                ],

                onChanged: (value) {
                  _currentProgress = value!;
                },
              ),

              SizedBox(
                height: 20,
              ),

              DropdownButtonFormField(
                initialValue: _dificulty,
                decoration: InputDecoration(
                  labelText: "Dificulty",
                  border: OutlineInputBorder(),
                ),

                items: [
                  DropdownMenuItem(
                    value: Dificulty.EASY,
                    child: Text("EASY - 5pt"),
                  ),
                  DropdownMenuItem(
                    value: Dificulty.MEDIUM,
                    child: Text("MEDIUM - 10pt"),
                  ),
                  DropdownMenuItem(
                    value: Dificulty.HARD,
                    child: Text("HARD - 20pt"),
                  ),
                ],

                onChanged: (value) {
                  _dificulty = value!;
                },
              ),

              SizedBox(
                height: 20,
              ),

              ElevatedButton(
                child: Text('Create'),
                onPressed: _submitform,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
