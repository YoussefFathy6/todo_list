import 'package:bloc/bloc.dart';
import 'package:todo_list/controllers/task_event.dart';
import 'package:todo_list/controllers/task_state.dart';
import 'package:todo_list/models/task_model.dart';
import 'package:uuid/uuid.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(InitTask()) {
    on<addTaskEvent>((event, emit) {
      print(event.titleController.text);
      final model = TaskModel(
        id: Uuid().v4(),
        title: event.titleController.text,
        isChecked: false,
      );
      emit(UpdateTask([...state.tasks, model]));
      event.titleController.clear();
    });
    on<removeTaskEvent>((event, emit) {
      final List<TaskModel> newList = state.tasks
          .where((task) => task.id != event.id)
          .toList();
      emit(UpdateTask(newList));
    });
    on<changeTaskStatEvent>((event, emit) {
      final List<TaskModel> newList = state.tasks.map((selectedTask) {
        return selectedTask.id == event.id
            ? selectedTask.copyWith(isChecked: !selectedTask.isChecked)
            : selectedTask;
      }).toList();
      emit(UpdateTask(newList));
    });
  }
}
