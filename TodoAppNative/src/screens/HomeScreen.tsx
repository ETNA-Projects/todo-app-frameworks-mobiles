import React, { useEffect, useState } from "react";
import { View, Text, SectionList, Pressable, StyleSheet, TouchableOpacity } from "react-native";
import { fetchTodos, updateTodo } from "../services/todo.service";
import { ITodo } from "../types/todo.interface";
import Feather from "react-native-vector-icons/Feather";
import { useNavigation } from "@react-navigation/native";

const COLORS = {
  primary: "#2F80ED",
  secondary: "#828282",
  background: "#F8F9FA",
  text: "#333333",
  success: "#27AE60",
  danger: "#EB5757",
  white: "#FFFFFF",
  warning: "#F2C94C",
};

export default function TasksPage() {
  const [todos, setTodos] = useState<ITodo[]>([]);
  const navigation = useNavigation();


  // Tri des tâches
  const importantTodos = todos.filter(todo => !todo.completed && todo.isImportant);
  const normalTodos = todos.filter(todo => !todo.completed && !todo.isImportant);
  const completedTodos = todos.filter(todo => todo.completed);

  useEffect(() => {
    loadTodos();
  }, []);

  const loadTodos = async () => {
    try {
      const data = await fetchTodos();
      setTodos(data);
    } catch (error) {
      console.error("Error fetching todos:", error);
    }
  };

  const handleQuickComplete = async (item: ITodo) => {
    try {
      const isCompleted: boolean = item.completed ? false : true;
      await updateTodo({ ...item, completed: isCompleted });
      loadTodos();
    } catch (error) {
      console.error("Error updating todo:", error);
    }
  };

  const handleQuickUncomplete = async (item: ITodo) => {
    try {
      await updateTodo({ ...item, completed: false });
      loadTodos();
    } catch (error) {
      console.error("Error updating todo:", error);
    }
  };

  const TodoItem = ({ item }: { item: ITodo }) => (
    <Pressable
      onPress={() => navigation.navigate("TaskDetailsScreen", { id: item.id })}
      style={({ pressed }) => [
        styles.todoItem,
        {
          opacity: pressed ? 0.8 : 1,
          borderLeftWidth: 4,
          borderLeftColor: item.isImportant ? COLORS.warning : 'transparent'
        }
      ]}
    >
      <TouchableOpacity
        style={styles.checkbox}
        onPress={() => handleQuickComplete(item)}
      >
        <Feather
          name={item.completed ? "check-square" : "square"}
          size={24}
          color={item.completed ? COLORS.success : COLORS.secondary}
        />
      </TouchableOpacity>

      <View style={styles.todoContent}>
        <Text style={[
          styles.todoTitle,
          item.completed && styles.completedText
        ]}>
          {item.title}
        </Text>

        <View style={styles.statusContainer}>
          {item.isImportant && (
            <Feather
              name="alert-triangle"
              size={14}
              color={COLORS.warning}
              style={styles.iconSpacing}
            />
          )}
          <Text style={[
            styles.statusText,
            { color: item.completed ? COLORS.success : COLORS.secondary }
          ]}>
            {item.completed ? "Complétée" : `Échéance: ${new Date(item.createdAt).toLocaleDateString()}`}
          </Text>
        </View>
      </View>

      <Feather
        name="chevron-right"
        size={20}
        color={COLORS.secondary}
      />
    </Pressable>
  );

  return (
    <View style={styles.container}>
      <SectionList
        sections={[
          { title: "Tâches importantes", data: importantTodos },
          { title: "Tâches en cours", data: normalTodos },
          { title: "Tâches complétées", data: completedTodos },
        ]}
        keyExtractor={(item) => item.id.toString()}
        renderItem={({ item }) => <TodoItem item={item} />}
        renderSectionHeader={({ section }) => (
          <View style={styles.sectionHeader}>
            <View style={styles.headerTitleContainer}>
              {section.title === "Tâches importantes" && (
                <Feather name="alert-triangle" size={18} color={COLORS.warning} />
              )}
              <Text style={styles.sectionTitle}>{section.title}</Text>
            </View>
            <Text style={styles.sectionCount}>{section.data.length} tâches</Text>
          </View>
        )}
        ListEmptyComponent={
          <View style={styles.emptyState}>
            <Feather name="check-square" size={40} color={COLORS.primary} />
            <Text style={styles.emptyText}>Aucune tâche à afficher</Text>
          </View>
        }
        contentContainerStyle={styles.listContent}
      />

      <TouchableOpacity
        style={styles.fab}
        onPress={() => navigation.navigate("AddTodoScreen")}
      >
        <Feather name="plus" size={24} color={COLORS.white} />
      </TouchableOpacity>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: COLORS.background,
  },
  listContent: {
    padding: 20,
  },
  sectionHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    backgroundColor: COLORS.white,
    paddingVertical: 16,
    paddingHorizontal: 20,
    borderBottomWidth: 1,
    borderBottomColor: '#EDEDED',
    marginTop: 20,
  },
  headerTitleContainer: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
  },
  sectionTitle: {
    fontSize: 18,
    fontWeight: '600',
    color: COLORS.text,
  },
  sectionCount: {
    fontSize: 14,
    color: COLORS.secondary,
  },
  todoItem: {
    backgroundColor: COLORS.white,
    borderRadius: 12,
    padding: 16,
    marginVertical: 8,
    flexDirection: 'row',
    alignItems: 'center',
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.05,
    shadowRadius: 4,
    elevation: 2,
  },
  checkbox: {
    marginRight: 16,
  },
  todoContent: {
    flex: 1,
    marginRight: 16,
  },
  todoTitle: {
    fontSize: 16,
    fontWeight: '500',
    color: COLORS.text,
    marginBottom: 4,
  },
  completedText: {
    textDecorationLine: 'line-through',
    color: COLORS.secondary,
  },
  statusContainer: {
    flexDirection: 'row',
    alignItems: 'center',
  },
  statusText: {
    fontSize: 14,
  },
  iconSpacing: {
    marginRight: 6,
  },
  fab: {
    position: 'absolute',
    bottom: 30,
    right: 30,
    backgroundColor: COLORS.primary,
    width: 56,
    height: 56,
    borderRadius: 28,
    justifyContent: 'center',
    alignItems: 'center',
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.1,
    shadowRadius: 8,
    elevation: 4,
  },
  emptyState: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    padding: 40,
  },
  emptyText: {
    fontSize: 16,
    color: COLORS.secondary,
    marginTop: 16,
  },
});