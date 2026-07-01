import 'package:equatable/equatable.dart';
import 'package:todo_list/models/task_model.dart';

sealed class TaskState extends Equatable {
  final List<TaskModel> tasks;

  const TaskState(this.tasks);
  @override
  List<Object?> get props => [tasks];
}

final class InitTask extends TaskState {
  InitTask() : super([]);
}

final class UpdateTask extends TaskState {
  const UpdateTask(super.tasks);
}
