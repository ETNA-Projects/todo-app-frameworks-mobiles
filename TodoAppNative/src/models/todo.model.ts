export class Todo {
  constructor(
    public id: string,
    public title: string,
    public description: string,
    public isImportant: boolean,
    public completed: boolean,
    public createdAt: Date
  ) { }

  static fromJson(json: any): Todo {
    return new Todo(
      json.id,
      json.title,
      json.description,
      json.isImportant,
      json.completed,
      new Date(json.createdAt)
    );
  }

  static toJson(todo: Todo): any {
    return {
      title: todo.title,
      description: todo.description,
      isImportant: todo.isImportant,
      completed: todo.completed,
      createdAt: todo.createdAt ? todo.createdAt.toISOString() : null,
    };
  }


}