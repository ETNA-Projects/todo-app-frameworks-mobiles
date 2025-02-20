import { Stack } from "expo-router";

export default function TasksLayout() {
  return (
    <Stack>
      <Stack.Screen
        name="index"
        options={{
          headerShown: false,
        }}
      />
      <Stack.Screen
        name="[id]/index"
        options={{
          headerShown: true,
          headerBackVisible: true,
          title: "Task Details",
        }}
      />
      <Stack.Screen
        name="add"
        options={{
          headerShown: true,
          headerBackVisible: false, // Pas de flèche
          title: "Add Task",
        }}
      />
      <Stack.Screen
        name="[id]/edit"
        options={{
          headerShown: true,
          headerBackVisible: false, // Pas de flèche
          title: "Edit Task",
        }}
      />
    </Stack>
  );
}
