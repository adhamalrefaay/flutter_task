import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(TodoState());

  void addTask(String task) {
    if (task.trim().isEmpty) return;
    final newList = List<String>.from(state.tasks)..add(task);
    emit(state.copyWith(tasks: newList));
  }

  void deleteTask(int index) {
    final newList = List<String>.from(state.tasks)..removeAt(index);
    emit(state.copyWith(tasks: newList));
  }
}