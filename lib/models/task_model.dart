import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

var uuid = Uuid();

enum Progress {
  TODO,
  STARTED,
  DONE
}

enum Dificulty {
  EASY,
  MEDIUM,
  HARD
}

class TaskModel {

  TaskModel(
    {
      required this.userId,
      required this.progress,
      required this.dificulty,
      required this.title,
      required this.description,
      required this.id,
      required this.timestamp,
    }
  );

  String id;
  String userId;
  Progress progress;
  Dificulty dificulty;
  String title;
  String description;
  Timestamp timestamp;  
}