import React from "react";
import { NavigationContainer } from "@react-navigation/native";
import { createNativeStackNavigator } from "@react-navigation/native-stack";
import { SafeAreaProvider } from "react-native-safe-area-context";
import TasksScreen from "./src/screens/HomeScreen";
import TaskDetailsScreen from "./src/screens/TaskScreen";
import EditTodoScreen from "./src/screens/EditTaskScreen";
import AddTodoScreen from "./src/screens/AddTodoScreen";
import { StatusBar } from "react-native";

const Stack = createNativeStackNavigator();

export default function App() {
  return (
    <SafeAreaProvider>
      <NavigationContainer>
        <StatusBar barStyle="dark-content" backgroundColor="#F8F9FA" />
        <Stack.Navigator initialRouteName="TasksScreen">
          <Stack.Screen name="TasksScreen" component={TasksScreen} options={{ title: "Liste des tâches" }} />
          <Stack.Screen name="TaskDetailsScreen" component={TaskDetailsScreen} options={{ title: "Détails de la tâche" }} />
          <Stack.Screen name="EditTodoScreen" component={EditTodoScreen} options={{ title: "Modifier la tâche" }} />
          <Stack.Screen name="AddTodoScreen" component={AddTodoScreen} options={{ title: "Nouvelle tâche" }} />
        </Stack.Navigator>
      </NavigationContainer>
    </SafeAreaProvider>
  );
}