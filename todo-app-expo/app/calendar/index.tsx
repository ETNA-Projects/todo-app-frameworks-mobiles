import React, { useState, useEffect } from "react";
import { View, StyleSheet, Text } from "react-native";
import { Calendar, DateData } from "react-native-calendars";
import TaskList from "../../components/TaskList";
import { getTasks } from "../../utils/storage";
import { ITodo } from "../../types/todo.interface";

export default function CalendarPage() {
  const [selectedDate, setSelectedDate] = useState<Date>(new Date());
  const [tasks, setTasks] = useState<ITodo[]>([]);

  useEffect(() => {
    loadTasks(selectedDate);
  }, [selectedDate]);

  const loadTasks = async (date: Date) => {
    const allTasks = await getTasks();
    const formattedDate = date.toISOString().split("T")[0]; // Format YYYY-MM-DD
    const filteredTasks = allTasks.filter((task) => task.date.toISOString().split("T")[0] === formattedDate);
    setTasks(filteredTasks);
  };

  const handleDayPress = (day: DateData) => {
    setSelectedDate(new Date(day.dateString)); // Convertir `dateString` en `Date`
  };

  return (
    <View style={styles.container}>
      <Calendar
        onDayPress={handleDayPress}
        markedDates={{
          [selectedDate.toISOString().split("T")[0]]: { selected: true, marked: tasks.length > 0 },
        }}
      />
      {tasks.length > 0 ? (
        <TaskList tasks={tasks} />
      ) : (
        <Text style={styles.noTaskText}>No tasks for this date.</Text>
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    padding: 20,
  },
  noTaskText: {
    textAlign: "center",
    marginTop: 20,
    fontSize: 16,
    color: "gray",
  },
});
