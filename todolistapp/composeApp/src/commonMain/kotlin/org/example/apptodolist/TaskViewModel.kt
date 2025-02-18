package org.example.apptodolist

import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import kotlinx.datetime.Clock
import kotlinx.datetime.LocalDateTime

class TaskViewModel {
    private var taskIdCounter = 0
    var tasks = mutableStateListOf<Task>()
        private set

    var newTaskTitle by mutableStateOf("")
    var newTaskDescription by mutableStateOf("")
    //var newTaskDueDate by mutableStateOf<LocalDateTime?>(null)
    var newTaskIsImportant by mutableStateOf(false)

    fun addTask() {
        println("\n\naddTask() appelé\n\n\n")
        if (newTaskTitle.isNotBlank()) {
            println("\n\nAPRES LE IF \n\n\n")
            tasks.add(
                Task(
                    id = taskIdCounter++,
                    title = newTaskTitle,
                    description = newTaskDescription,
                    //dueDate = newTaskDueDate!!,
                    createdAt = Clock.System.now(),
                    isCompleted = false,
                    isImportant = newTaskIsImportant
                )
            )
            println("Tâches ajoutées : ${tasks.size}")
            // Réinitialiser les champs après l'ajout
            newTaskTitle = ""
            newTaskDescription = ""
            //newTaskDueDate = null
            newTaskIsImportant = false
        }
    }

    fun toggleTaskComplete(taskId: Int) {
        val task = tasks.find { it.id == taskId }
        task?.let {
            val updatedTask = it.copy(isCompleted = !it.isCompleted)
            // Si la tâche est maintenant validée, on la place en bas de la liste
            if (updatedTask.isCompleted) {
                tasks.remove(it) // Retirer la tâche de la liste
                tasks.add(updatedTask) // Ajouter la tâche validée en bas
            } else {
                tasks[tasks.indexOf(it)] = updatedTask // Sinon on met à jour la tâche dans sa place initiale
            }
        }
    }

    fun toggleTaskImportant(taskId: Int) {
        val task = tasks.find { it.id == taskId }
        task?.let {
            val updatedTask = it.copy(isImportant = !it.isImportant)
            tasks[tasks.indexOf(it)] = updatedTask
        }
    }



}