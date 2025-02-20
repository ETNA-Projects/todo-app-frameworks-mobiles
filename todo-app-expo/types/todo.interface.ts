export interface ITodo {
  id: string;
  title: string;
  description: string;
  isImportant: boolean;
  isCompleted: boolean;
  dueDate: Date;
  createdAt: Date;
}
