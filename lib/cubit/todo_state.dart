class TodoState {
  final List<String> tasks;
  
  TodoState({this.tasks = const []});

  TodoState copyWith({List<String>? tasks}) {
    return TodoState(tasks: tasks ?? this.tasks);
  }
}