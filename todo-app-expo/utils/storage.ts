import AsyncStorage from "@react-native-async-storage/async-storage";
import { Task } from "../types/todo.interface";

const TASKS_KEY = "tasks";

export async function getTasks(): Promise<Task[]> {
  try {
    const jsonValue = await AsyncStorage.getItem(TASKS_KEY);
    return jsonValue ? JSON.parse(jsonValue) : [];
  } catch (error) {
    console.error("Failed to get tasks:", error);
    return [];
  }
}

export async function saveTasks(tasks: Task[]): Promise<void> {
  try {
    const jsonValue = JSON.stringify(tasks);
    await AsyncStorage.setItem(TASKS_KEY, jsonValue);
  } catch (error) {
    console.error("Failed to save tasks:", error);
  }
}

export async function clearTasks(): Promise<void> {
  try {
    await AsyncStorage.removeItem(TASKS_KEY);
    console.log("Tasks storage cleared!");
  } catch (error) {
    console.error("Failed to clear tasks:", error);
  }
}

export async function clearTask(id: string): Promise<void> {
  try {
    const tasks = await getTasks();
    const updatedTasks = tasks.filter((task) => task.id !== id);
    await saveTasks(updatedTasks);
  } catch (error) {
    console.error("Failed to clear task:", error);
  }
}
