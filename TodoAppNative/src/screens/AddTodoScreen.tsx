import React, { useState } from "react";
import { View, TextInput, StyleSheet, ScrollView, TouchableOpacity, Text } from "react-native";
import { createTodo } from "../services/todo.service";
import { useNavigation } from "@react-navigation/native";
import Feather from "react-native-vector-icons/Feather";
import DatePicker from "../components/DatePicker";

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

export default function AddTodoScreen() {
  const navigation = useNavigation(); // 🔥 Remplace `useRouter()`
  const [title, setTitle] = useState("");
  const [description, setDescription] = useState("");
  const [isImportant, setIsImportant] = useState(false);
  const [dueDate, setDueDate] = useState(new Date());
  const [showDatePicker, setShowDatePicker] = useState(false);

  const handleAddTodo = async () => {
    try {
      await createTodo({
        title,
        description,
        completed: false,
        isImportant,
        createdAt: dueDate,
      });
      navigation.navigate("TasksScreen");
    } catch (error) {
      console.error("Error creating todo:", error);
    }
  };

  return (
    <View style={styles.container}>
      <ScrollView contentContainerStyle={styles.scrollContent}>
        <View style={styles.card}>
          {/* Titre */}
          <View style={styles.inputContainer}>
            <Feather name="edit-3" size={20} color={COLORS.secondary} />
            <TextInput
              style={styles.input}
              placeholder="Titre de la tâche"
              placeholderTextColor={COLORS.secondary}
              value={title}
              onChangeText={setTitle}
            />
          </View>

          {/* Description */}
          <View style={styles.inputContainer}>
            <Feather name="align-left" size={20} color={COLORS.secondary} />
            <TextInput
              style={[styles.input, { height: 100 }]}
              placeholder="Description"
              placeholderTextColor={COLORS.secondary}
              multiline
              value={description}
              onChangeText={setDescription}
            />
          </View>

          {/* Date d'échéance */}
          <View style={styles.inputContainer}>
            <Feather name="calendar" size={20} color={COLORS.secondary} />
            <TouchableOpacity
              style={styles.dateContainer}
              onPress={() => setShowDatePicker(true)}
            >
              <Text style={styles.dateText}>
                {dueDate.toLocaleDateString('fr-FR', {
                  weekday: 'long',
                  day: 'numeric',
                  month: 'long',
                  year: 'numeric'
                })}
              </Text>
              <Feather name="edit-2" size={16} color={COLORS.primary} />
            </TouchableOpacity>
            <DatePicker
              value={dueDate}
              onChange={setDueDate}
              isVisible={showDatePicker}
              onClose={() => setShowDatePicker(false)}
            />
          </View>

          {/* Importance */}
          <View style={styles.switchContainer}>
            <View style={styles.switchLabel}>
              <Feather name="alert-octagon" size={20} color={COLORS.secondary} />
              <Text style={styles.label}>Tâche importante</Text>
            </View>
            <TouchableOpacity
              style={[
                styles.toggleButton,
                isImportant && styles.toggleButtonActive
              ]}
              onPress={() => setIsImportant(!isImportant)}
            >
              <View style={[
                styles.toggleCircle,
                isImportant && styles.toggleCircleActive
              ]} />
            </TouchableOpacity>
          </View>
        </View>
      </ScrollView>

      {/* Bouton de sauvegarde */}
      <TouchableOpacity
        style={styles.saveButton}
        onPress={handleAddTodo}
      >
        <Feather name="save" size={20} color={COLORS.white} />
        <Text style={styles.saveButtonText}>Créer la tâche</Text>
      </TouchableOpacity>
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
});