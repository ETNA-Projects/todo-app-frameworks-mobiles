import React, { useEffect, useState } from "react";
import { View, Text, StyleSheet, TouchableOpacity, ScrollView, ActivityIndicator, Alert } from "react-native";
import { useLocalSearchParams, useRouter } from "expo-router";
import { fetchTodoById, updateTodo, deleteTodo } from "../../../services/todo.service";
import { ITodo } from "../../../types/todo.interface";
import { Feather } from "@expo/vector-icons";
import DatePicker from "../../../components/DatePicker";

const COLORS = {
  primary: "#2F80ED",
  secondary: "#828282",
  background: "#F8F9FA",
  text: "#333333",
  success: "#27AE60",
  danger: "#EB5757",
  white: "#FFFFFF",
  cardBackground: "#FFFFFF",
};

export default function TaskDetailsPage() {
  const { id: idParam } = useLocalSearchParams();
  const id = Number(idParam);
  const router = useRouter();
  const [todo, setTodo] = useState<ITodo | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    if (!id) return;

    const loadTask = async () => {
      try {
        const data = await fetchTodoById(id);
        setTodo(data);
      } catch (error) {
        console.error("Error fetching todo:", error);
      } finally {
        setLoading(false);
      }
    };

    loadTask();
  }, [id]);

  const handleDelete = async () => {
    if (!todo) return;

    Alert.alert(
      "Confirmer la suppression",
      "Êtes-vous sûr de vouloir supprimer cette tâche ?",
      [
        { text: "Annuler", style: "cancel" },
        { text: "Supprimer", onPress: confirmDelete }
      ]
    );
  };

  const confirmDelete = async () => {
    try {
      await deleteTodo(id);
      router.replace("/tasks");
    } catch (error) {
      console.error("Error deleting task:", error);
    }
  };

  const handleDateChange = (newDate: Date) => {
    if (!todo) return;
    const updatedTodo: ITodo = { ...todo, dueDate: newDate };
    setTodo(updatedTodo);
    updateTodo(updatedTodo);
  };

  if (loading) {
    return (
      <View style={styles.loadingContainer}>
        <ActivityIndicator size="large" color={COLORS.primary} />
      </View>
    );
  }

  if (!todo) {
    return (
      <View style={styles.emptyContainer}>
        <Feather name="alert-circle" size={40} color={COLORS.secondary} />
        <Text style={styles.emptyText}>Tâche introuvable</Text>
      </View>
    );
  }

  return (
    <View style={styles.container}>
      <ScrollView contentContainerStyle={styles.scrollContent}>
        {/* Carte principale */}
        <View style={styles.card}>
          <View style={styles.statusBadge}>
            <Feather
              name={todo.isCompleted ? "check-circle" : "clock"}
              size={16}
              color={todo.isCompleted ? COLORS.success : COLORS.secondary}
            />
            <Text style={[
              styles.statusText,
              { color: todo.isCompleted ? COLORS.success : COLORS.secondary }
            ]}>
              {todo.isCompleted ? " Complétée" : " En cours"}
            </Text>
          </View>

          <Text style={styles.title}>{todo.title}</Text>

          <Text style={styles.detailLabel}>Description :</Text>
          <Text style={styles.description}>{todo.description}</Text>

        </View>
      </ScrollView>

      {/* Barre d'actions fixe */}
      <View style={styles.actionBar}>
        <TouchableOpacity
          style={[styles.actionButton, styles.editButton]}
          onPress={() => router.push(`/tasks/${id}/edit`)}
        >
          <Feather name="edit" size={20} color={COLORS.white} />
          <Text style={styles.buttonText}>Modifier</Text>
        </TouchableOpacity>

        <TouchableOpacity
          style={[styles.actionButton, styles.deleteButton]}
          onPress={handleDelete}
        >
          <Feather name="trash-2" size={20} color={COLORS.white} />
          <Text style={styles.buttonText}>Supprimer</Text>
        </TouchableOpacity>
      </View>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: COLORS.background,
  },
  scrollContent: {
    padding: 20,
  },
  loadingContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
  },
  emptyContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    padding: 40,
  },
  emptyText: {
    fontSize: 18,
    color: COLORS.secondary,
    marginTop: 16,
  },
  card: {
    backgroundColor: COLORS.cardBackground,
    borderRadius: 16,
    padding: 24,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.1,
    shadowRadius: 8,
    elevation: 4,
  },
  statusBadge: {
    flexDirection: 'row',
    alignItems: 'center',
    marginBottom: 16,
    padding: 8,
    backgroundColor: COLORS.background,
    borderRadius: 8,
    alignSelf: 'flex-start',
  },
  statusText: {
    fontSize: 14,
    fontWeight: '500',
  },
  title: {
    fontSize: 24,
    fontWeight: '600',
    color: COLORS.text,
    marginBottom: 12,
  },
  description: {
    fontSize: 16,
    color: COLORS.text,
    lineHeight: 24,
    marginBottom: 24,
  },
  detailSection: {
    flexDirection: 'row',
    alignItems: 'center',
    marginTop: 16,
    paddingTop: 16,
    borderTopWidth: 1,
    borderTopColor: '#EDEDED',
  },
  detailLabel: {
    fontSize: 14,
    color: COLORS.secondary,
    marginLeft: 8,
    marginRight: 12,
    marginTop: 8,
    marginBottom: 8,
  },
  datePicker: {
    flex: 1,
    marginLeft: 8,
  },
  actionBar: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    padding: 20,
    borderTopWidth: 1,
    borderTopColor: '#EDEDED',
    backgroundColor: COLORS.white,
  },
  actionButton: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingVertical: 12,
    paddingHorizontal: 20,
    borderRadius: 8,
    gap: 8,
  },
  editButton: {
    backgroundColor: COLORS.primary,
  },
  deleteButton: {
    backgroundColor: COLORS.danger,
  },
  buttonText: {
    color: COLORS.white,
    fontWeight: '500',
  },
});