class Todolist {
  final String id;
  final String title;
  final bool isCompleted;

  const Todolist({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  Todolist copyWith({String? id, String? title, bool? isCompleted}) {
    return Todolist(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
