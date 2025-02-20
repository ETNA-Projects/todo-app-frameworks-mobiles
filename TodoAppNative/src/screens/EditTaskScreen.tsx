import React, { useState, useEffect } from "react";
import { View, Text, TextInput, StyleSheet, ScrollView, TouchableOpacity, ActivityIndicator } from "react-native";
import { fetchTodoById, updateTodo } from "../services/todo.service";
import { ITodo } from "../types/todo.interface";
import { useNavigation, useRoute } from "@react-navigation/native"; // 🔥 Remplacement Expo Router
import Feather from "react-native-vector-icons/Feather"; // ✅ Ajout des icônes
import DatePicker from "../components/DatePicker"; // ✅ Import relatif

const COLORS = {
  primary: "#2F80ED",
  secondary: "#828282",
  background: "#F8F9FA",
  text: "#333333",
  success: "#27AE60",
  danger: "#EB5757",
  white: "#FFFFFF",
  cardBackground: "#FFFFFF",
  border: "#E0E0E0",
};

export default function EditTodoScreen() {
  const navigation = useNavigation();
  const route = useRoute();
  const id = route.params?.id as number;
  const [todo, setTodo] = useState<ITodo | null>(null);
  const [loading, setLoading] = useState(true);
  const [showDatePicker, setShowDatePicker] = useState(false);

  useEffect(() => {
    if (!id || isNaN(id)) {
      navigation.navigate("TasksScreen");
      return;
    }

    const loadTodo = async () => {
      try {
        const data = await fetchTodoById(id);
        setTodo(data);
      } catch (error) {
        console.error("Error fetching todo:", error);
      } finally {
        setLoading(false);
      }
    };

    loadTodo();
  }, [id]);

  const handleUpdateTodo = async () => {
    if (!todo) return;

    try {
      await updateTodo(todo);
      navigation.navigate("TasksScreen"); // 🔥 Remplace router.replace("/tasks")
    } catch (error) {
      console.error("Error updating todo:", error);
    }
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
        {/* Carte d'édition */}
        <View style={styles.card}>
          {/* Champ Titre */}
          <View style={styles.inputContainer}>
            <Feather name="edit-3" size={20} color={COLORS.secondary} />
            <TextInput
              style={styles.input}
              placeholder="Titre de la tâche"
              placeholderTextColor={COLORS.secondary}
              value={todo.title}
              onChangeText={(text) => setTodo({ ...todo, title: text })}
            />
          </View>

          {/* Champ Description */}
          <View style={styles.inputContainer}>
            <Feather name="align-left" size={20} color={COLORS.secondary} />
            <TextInput
              style={[styles.input, { height: 100 }]}
              placeholder="Description"
              placeholderTextColor={COLORS.secondary}
              multiline
              value={todo.description}
              onChangeText={(text) => setTodo({ ...todo, description: text })}
            />
          </View>

          {/* Sélecteur de date */}
          <View style={styles.inputContainer}>
            <Feather name="calendar" size={20} color={COLORS.secondary} />
            <TouchableOpacity
              style={styles.dateContainer}
              onPress={() => setShowDatePicker(true)}
            >
              <Text style={styles.dateText}>
                {new Date(todo.createdAt).toLocaleDateString('fr-FR', {
                  weekday: 'long',
                  day: 'numeric',
                  month: 'long',
                  year: 'numeric'
                })}
              </Text>
              <Feather name="edit-2" size={16} color={COLORS.primary} />
            </TouchableOpacity>

            <DatePicker
              value={new Date(todo.createdAt)}
              onChange={(date) => setTodo({ ...todo, createdAt: date })}
              isVisible={showDatePicker}
              onClose={() => setShowDatePicker(false)}
            />
          </View>

          {/* Switch Importance */}
          <View style={styles.switchContainer}>
            <View style={styles.switchLabel}>
              <Feather name="alert-octagon" size={20} color={COLORS.secondary} />
              <Text style={styles.label}>Tâche importante</Text>
            </View>
            <TouchableOpacity
              style={[
                styles.toggleButton,
                todo.isImportant && styles.toggleButtonActive
              ]}
              onPress={() => setTodo({ ...todo, isImportant: !todo.isImportant })}
            >
              <View style={[
                styles.toggleCircle,
                todo.isImportant && styles.toggleCircleActive
              ]} />
            </TouchableOpacity>
          </View>
        </View>
      </ScrollView>

      {/* Bouton de sauvegarde */}
      <TouchableOpacity
        style={styles.saveButton}
        onPress={handleUpdateTodo}
      >
        <Feather name="save" size={20} color={COLORS.white} />
        <Text style={styles.saveButtonText}>Enregistrer les modifications</Text>
      </TouchableOpacity>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: COLORS.background,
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
  scrollContent: {
    padding: 20,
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
  inputContainer: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 12,
    marginBottom: 24,
  },
  input: {
    flex: 1,
    fontSize: 16,
    color: COLORS.text,
    borderWidth: 1,
    borderColor: COLORS.border,
    borderRadius: 8,
    padding: 14,
  },
  datePicker: {
    flex: 1,
    padding: 14,
  },
  switchContainer: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginTop: 16,
  },
  switchLabel: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 8,
  },
  label: {
    fontSize: 16,
    color: COLORS.text,
  },
  toggleButton: {
    width: 50,
    height: 28,
    borderRadius: 14,
    backgroundColor: '#E0E0E0',
    padding: 2,
    justifyContent: 'center',
  },
  toggleButtonActive: {
    backgroundColor: COLORS.primary,
  },
  toggleCircle: {
    width: 24,
    height: 24,
    borderRadius: 12,
    backgroundColor: COLORS.white,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 3,
    elevation: 2,
  },
  toggleCircleActive: {
    transform: [{ translateX: 22 }],
  },
  saveButton: {
    backgroundColor: COLORS.primary,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    padding: 18,
    margin: 20,
    borderRadius: 12,
    gap: 12,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.1,
    shadowRadius: 8,
    elevation: 4,
  },
  saveButtonText: {
    color: COLORS.white,
    fontSize: 16,
    fontWeight: '600',
  },
  dateContainer: {
    flex: 1,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
    backgroundColor: COLORS.white,
    borderWidth: 1,
    borderColor: COLORS.border,
    borderRadius: 8,
    padding: 14,
    marginLeft: 12,
  },
  dateText: {
    fontSize: 16,
    color: COLORS.text,
  },
});