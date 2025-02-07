import React from "react";
import { View, Text, FlatList, StyleSheet } from "react-native";
import { Task } from "../types/todo.interface";

interface TaskListProps {
  tasks: Task[];
}

const TaskList: React.FC<TaskListProps> = ({ tasks }) => {
  if (tasks.length === 0) {
    return <Text>No tasks for this date.</Text>;
  }

  return (
    <FlatList
      data={tasks}
      keyExtractor={(item) => item.id}
      renderItem={({ item }) => (
        <View style={styles.task}>
          <Text style={styles.title}>{item.title}</Text>
          <Text>{item.important}</Text>
        </View>
      )}
    />
  );
};

const styles = StyleSheet.create({
  task: {
    padding: 10,
    borderBottomWidth: 1,
    borderBottomColor: "#ccc",
  },
  title: {
    fontWeight: "bold",
  },
});

export default TaskList;
