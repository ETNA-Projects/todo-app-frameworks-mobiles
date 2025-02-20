class ToDo {
  final int id;
  final String title;
  final String description;
  final bool isCompleted;
  final bool isImportant;
  final DateTime dueDate;
  final DateTime createdAt;

  ToDo({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.isImportant,
    required this.dueDate,
    required this.createdAt
    
  });

  ToDo copyWith({
    int? id,
    String? title,
    String? description,
    bool? isCompleted,
    bool? isImportant,
    DateTime? dueDate,
    DateTime? createdAt
  }) {
    return ToDo(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      isImportant: isImportant ?? this.isImportant,
      dueDate: dueDate ?? this.dueDate,
      createdAt: createdAt ?? this.createdAt
    );
  }

  factory ToDo.fromJson(Map<String, dynamic> json) {
    try {
      return ToDo(
        id: json['id'] ?? 0,
        title: json['title'] ?? '',
        description: json['description'] ?? '',
        isCompleted: json['isCompleted'] ?? false,
        isImportant: json['isImportant'] ?? false,
        dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : DateTime.now(),
        createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now()
      );
    } catch (e) {
      throw FormatException('Invalid JSON format: $e');
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'isImportant': isImportant,
      'dueDate': dueDate.toIso8601String(),
      'createdAt': createdAt.toIso8601String()
    };
  }

  factory ToDo.fromMap(Map<String, dynamic> map) {
    return ToDo(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      isCompleted: map['isCompleted'],
      isImportant: map['isImportant'],
      dueDate: map['dueDate'] != null ? DateTime.parse(map['dueDate']) :  DateTime.now(),
      createdAt: DateTime.parse(map['createdAt'])
    );
  }

  @override
  String toString() {
    return 'ToDo(id: $id, title: $title, description: $description, isCompleted: $isCompleted, isImportant: $isImportant, dueDate: $dueDate, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ToDo &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.isCompleted == isCompleted &&
        other.isImportant == isImportant &&
        other.dueDate == dueDate && 
        other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(id, title, description, isCompleted, isImportant, dueDate, createdAt);
}
