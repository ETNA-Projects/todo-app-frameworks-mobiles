package org.example.apptodolist

import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import io.ktor.client.*
import io.ktor.client.call.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.client.plugins.logging.*
import io.ktor.http.*
import io.ktor.serialization.kotlinx.json.*
import kotlinx.coroutines.*
import kotlinx.datetime.Clock
import kotlinx.datetime.Instant
import org.example.apptodolist.TaskApi
import kotlinx.serialization.json.Json

class TaskViewModel {
    private var taskIdCounter = 0
    var tasks = mutableStateListOf<Task>()
        private set

    var newTaskTitle by mutableStateOf("")
    var newTaskDescription by mutableStateOf("")
    var newTaskIsImportant by mutableStateOf(false)

    private val client = HttpClient {
        install(ContentNegotiation) {
            json()
        }
        install(Logging)
    }

    init {
        loadTasksFromApi()
    }

    /**
     * Charge les tâches depuis l'API
     */
    private fun loadTasksFromApi() {
        CoroutineScope(Dispatchers.IO).launch {
            try {
                val response: HttpResponse = client.get("http://85.31.237.14/todos") // Change l'URL si nécessaire
                if (response.status == HttpStatusCode.OK) {
                    val responseBody = response.bodyAsText() // Récupère le corps de la réponse en tant que texte
                    println("Réponse reçue : ${response.status}")
                    println("Contenu de la réponse : $responseBody")

                    // Désérialisation de la réponse en une liste de tâches
                    val taskDtos: List<TaskDto> = Json.decodeFromString(responseBody)

                    withContext(Dispatchers.Main) {
                        tasks.clear()
                        tasks.addAll(taskDtos.map {
                            Task(
                                id = it.id,
                                title = it.title,
                                description = it.description,
                                isCompleted = it.isCompleted,
                                isImportant = it.isImportant,
                                createdAt = Instant.parse(it.createdAt)
                            )
                        })
                    }
                } else {
                    println("Erreur : ${response.status}")
                }
            } catch (e: Exception) {
                println("Erreur lors du chargement des tâches : ${e.message}")
            }
        }
    }
    /**
     * Ajoute une nouvelle tâche à l'API et à la liste locale
     */
    fun addTask() {
        if (newTaskTitle.isNotBlank()) {
            CoroutineScope(Dispatchers.IO).launch {
                try {
                    val newTask = TaskDto(
                        id = taskIdCounter++,
                        title = newTaskTitle,
                        description = newTaskDescription,
                        isCompleted = false,
                        isImportant = newTaskIsImportant,
                        createdAt = Clock.System.now().toString(),
                        dueDate = null  // Ici, on passe null car tu n'as pas de date d'échéance définie pour le moment
                    )

                    println("Tâche à envoyer : $newTask")

                    val response = client.post("http://85.31.237.14/todos") {
                        contentType(ContentType.Application.Json)
                        setBody(newTask)
                    }

                    if (response.status == HttpStatusCode.Created) {
                        withContext(Dispatchers.Main) {
                            tasks.add(
                                Task(
                                    id = newTask.id,
                                    title = newTask.title,
                                    description = newTask.description,
                                    isCompleted = false,
                                    isImportant = newTask.isImportant,
                                    createdAt = Instant.parse(newTask.createdAt)
                                )
                            )
                            resetFields()
                        }
                    } else {
                        println("Erreur lors de l'ajout de la tâche : ${response.status}")
                    }
                } catch (e: Exception) {
                    println("Erreur lors de l'ajout de la tâche : ${e.message}")
                    println(e.stackTraceToString())
                }
            }
        }
    }

    /**
     * Bascule l'état "complété" d'une tâche et met à jour l'API
     */
    fun toggleTaskComplete(taskId: Int) {
        val task = tasks.find { it.id == taskId }
        task?.let {
            val updatedTask = it.copy(isCompleted = !it.isCompleted)

            CoroutineScope(Dispatchers.IO).launch {
                try {
                    val response = client.put("http://ton-api.com/taches/$taskId") {
                        contentType(ContentType.Application.Json)
                        setBody(updatedTask)
                    }

                    if (response.status == HttpStatusCode.OK) {
                        withContext(Dispatchers.Main) {
                            tasks.remove(it)
                            if (updatedTask.isCompleted) {
                                tasks.add(updatedTask) // Ajout en bas si validée
                            } else {
                                tasks.add(0, updatedTask) // Remise en haut sinon
                            }
                        }
                    } else {
                        println("Erreur lors de la mise à jour : ${response.status}")
                    }
                } catch (e: Exception) {
                    println("Erreur lors de la mise à jour : ${e.message}")
                }
            }
        }
    }

    /**
     * Bascule l'état "important" d'une tâche et met à jour l'API
     */
    fun toggleTaskImportant(taskId: Int) {
        val task = tasks.find { it.id == taskId }
        task?.let {
            val updatedTask = it.copy(isImportant = !it.isImportant)

            CoroutineScope(Dispatchers.IO).launch {
                try {
                    val response = client.put("http://ton-api.com/taches/$taskId") {
                        contentType(ContentType.Application.Json)
                        setBody(updatedTask)
                    }

                    if (response.status == HttpStatusCode.OK) {
                        withContext(Dispatchers.Main) {
                            tasks[tasks.indexOf(it)] = updatedTask
                        }
                    } else {
                        println("Erreur lors de la mise à jour : ${response.status}")
                    }
                } catch (e: Exception) {
                    println("Erreur lors de la mise à jour : ${e.message}")
                }
            }
        }
    }

    /**
     * Réinitialise les champs du formulaire après ajout
     */
    private fun resetFields() {
        newTaskTitle = ""
        newTaskDescription = ""
        newTaskIsImportant = false
    }
}
