import { Todo } from "@/models/todo.model";
import { ITodo } from "@/types/todo.interface";

const API_BASE_URL = "http://85.31.237.14";

// GET ALL
export async function fetchTodos(): Promise<ITodo[]> {
  try {
    const response = await fetch(`${API_BASE_URL}/todos`);
    if (!response.ok) {
      throw new Error(`Failed to fetch todos. Status: ${response.status}`);
    }
    return await response.json();
  } catch (error) {
    console.error("Error fetching todos:", error);
    throw error;
  }
}

// GET BY ID
export async function fetchTodoById(id: number): Promise<ITodo> {
  try {
    const response = await fetch(`${API_BASE_URL}/todos/${id}`);
    if (!response.ok) {
      throw new Error(`Failed to fetch todo ${id}. Status: ${response.status}`);
    }
    const fetchData = await response.json();
    return Todo.fromJson(fetchData[0]);
  } catch (error) {
    console.error("Error fetching todo by id:", error);
    throw error;
  }
}

// CREATE (POST)
export async function createTodo(data: Omit<ITodo, "id">): Promise<Todo> {
  try {
    const response = await fetch(`${API_BASE_URL}/todos`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(data),
    });

    if (!response.ok) {
      throw new Error(`Failed to create todo. Status: ${response.status}`);
    }

    return await response.json();
  } catch (error) {
    console.error("Error creating todo:", error);
    throw error;
  }
}

export async function updateTodo(todo: Todo): Promise<Todo> {
  try {
    // Nettoyage des données avant envoi
    const payload = {
      title: todo.title,
      description: todo.description,
      isCompleted: todo.isCompleted,
      isImportant: todo.isImportant,
      dueDate: todo.dueDate,
      createdAt: todo.createdAt,
    };

    const response = await fetch(`${API_BASE_URL}/todos/${todo.id}`, {
      method: "PUT",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(payload) // Utiliser JSON.stringify directement
    });

    if (!response.ok) {
      const errorData = await response.json();
      throw new Error(errorData.message || 'Update failed');
    }

    return await response.json();
  } catch (error) {
    console.error(`Error updating todo ${todo.id}:`, error);
    throw error;
  }
}

// DELETE
export async function deleteTodo(id: number): Promise<void> {
  try {
    const response = await fetch(`${API_BASE_URL}/todos/${id}`, {
      method: "DELETE",
    });

    if (!response.ok) {
      throw new Error(`Failed to delete todo ${id}. Status: ${response.status}`);
    }
  } catch (error) {
    console.error(`Error deleting todo ${id}:`, error);
    throw error;
  }
}
