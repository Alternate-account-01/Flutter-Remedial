class Todo {
  int? id;
  String title;
  String description;
  String category;
  bool isDone;

  Todo({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    this.isDone = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'isDone': isDone ? 1 : 0,
    };
  }

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      category: map['category'],
      isDone: map['isDone'] == 1,
    );
  }
}
