// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/widgets.dart';

sealed class TaskEvent {}

class addTaskEvent extends TaskEvent {
  final TextEditingController titleController;

  addTaskEvent(this.titleController);
}

class removeTaskEvent extends TaskEvent {
  final String id;
  removeTaskEvent(this.id);
}

class changeTaskStatEvent extends TaskEvent {
  final String id;
  changeTaskStatEvent(this.id);
}
