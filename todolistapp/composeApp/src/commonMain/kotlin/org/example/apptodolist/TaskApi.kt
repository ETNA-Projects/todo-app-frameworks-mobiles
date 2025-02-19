package org.example.apptodolist

import io.ktor.client.*
import io.ktor.client.call.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.serialization.kotlinx.json.*
import kotlinx.serialization.Serializable
import kotlinx.serialization.json.Json

@Serializable
data class TaskDto(
    val id: Int,
    val title: String,
    val description: String,
    val isCompleted: Boolean,
    val isImportant: Boolean,
    val dueDate: String?,
    val createdAt: String
)

class TaskApi {
    private val client = HttpClient {
        install(ContentNegotiation) {
            json(Json { ignoreUnknownKeys = true })  // Permet de gérer les clés inconnues dans la réponse JSON
        }
    }

    suspend fun fetchTasks(): List<TaskDto> {
        try {
            val response: HttpResponse = client.get("http://85.31.237.14/todos") // Mets l'URL correcte de ton API
            if (response.status.value == 200) {
                return response.body()  // Retourne la liste des tâches
            } else {
                // Gérer les erreurs HTTP ici (par exemple, afficher un message d'erreur)
                throw Exception("Erreur lors de la récupération des tâches : ${response.status}")
            }
        } catch (e: Exception) {
            // Gérer les exceptions liées à la requête (par exemple, erreur réseau)
            throw Exception("Une erreur s'est produite : ${e.message}")
        }
    }
}
