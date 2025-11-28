
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:taskup/widgets/create_task.dart';
import 'package:taskup/widgets/task_area.dart';
import 'package:taskup/widgets/task_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {


  void _openCreateTaskDialog() {
    showDialog(context: context, builder: (ctx) => CreateTask());
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () => FirebaseAuth.instance.signOut(), child: Text('Go to login screen')),
            // ElevatedButton(onPressed: () => context.go('/test'), child: Text('go to test')),
            ElevatedButton(onPressed: _openCreateTaskDialog, child: Text("Create new task")),
            Expanded(child: TaskArea()),

            SizedBox(height: 20,),

            Text(''),
          ],
        ),
      ),
    );
  }
}