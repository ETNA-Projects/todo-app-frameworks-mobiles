export class Todo {
  constructor(
    public id: string,
    public title: string,
    public description: string,
    public isImportant: boolean,
    public isCompleted: boolean,
    public dueDate: Date,
    public createdAt: Date
  ) { }

  static fromJson(json: any): Todo {
    return new Todo(
      json.id,
      json.title,
      json.description,
      json.isImportant,
      json.isCompleted,
      new Date(json.dueDate),
      new Date(json.createdAt)
    );
  }

  static toJson(todo: Todo): any {
    return {
      title: todo.title,
      description: todo.description,
      isImportant: todo.isImportant,
      isCompleted: todo.isCompleted,
      dueDate: todo.dueDate ? todo.dueDate.toISOString() : null,
      createdAt: todo.createdAt ? todo.createdAt.toISOString() : null,
    };
  }


}