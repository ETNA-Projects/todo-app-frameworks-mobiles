package org.example.apptodolist

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.Button
import androidx.compose.material.Card
import androidx.compose.material.Icon
import androidx.compose.material.IconButton
import androidx.compose.material.MaterialTheme
import androidx.compose.material.OutlinedTextField
import androidx.compose.material.Surface
import androidx.compose.material.Text
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.CheckCircle
import androidx.compose.material.icons.filled.Star
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.input.key.Key.Companion.Calendar
import androidx.compose.ui.unit.dp
import androidx.compose.ui.window.Dialog
import kotlinx.datetime.LocalDate
import org.jetbrains.compose.ui.tooling.preview.Preview


@Composable
@Preview
fun App() {
    //val viewModel = remember { TaskViewModel() }
    val viewModel = remember { mutableStateOf(TaskViewModel()) }.value

    var isDialogOpen by remember { mutableStateOf(false) }

    MaterialTheme {
        Column(modifier = Modifier.fillMaxSize().padding(16.dp)) {
            Button(onClick = { isDialogOpen = true }) {
                Text("Ajouter une tâche")
            }

            Spacer(modifier = Modifier.height(16.dp))

            // Liste des tâches
            LazyColumn {
                items(viewModel.tasks) { task ->
                    TaskItem(
                        task = task,
                        onToggleComplete = { viewModel.toggleTaskComplete(task.id) },
                        onToggleImportant = { viewModel.toggleTaskImportant(task.id) }
                    )
                }
            }
        }

//         Modal pour ajouter une tâche
        if (isDialogOpen) {
            AddTaskDialog(
                viewModel = viewModel,
                onClose = { isDialogOpen = false },
                onAdd = {
                    viewModel.addTask()
                    isDialogOpen = false
                }
            )
        }
    }
}

@Composable
fun AddTaskDialog(viewModel: TaskViewModel, onClose: () -> Unit, onAdd: () -> Unit) {
    //var selectedDate by remember { mutableStateOf<LocalDate?>(null) }
    //var isDatePickerOpen by remember { mutableStateOf(false) }

    Dialog(onDismissRequest = onClose) {
        Surface(modifier = Modifier.padding(16.dp), shape = MaterialTheme.shapes.medium) {
            Column(modifier = Modifier.fillMaxWidth().padding(16.dp)) {
                Text("Ajouter une tâche", style = MaterialTheme.typography.h6)

                OutlinedTextField(
                    value = viewModel.newTaskTitle,
                    onValueChange = { viewModel.newTaskTitle = it },
                    label = { Text("Titre") },
                    modifier = Modifier.fillMaxWidth()
                )

                Spacer(modifier = Modifier.height(8.dp))

                OutlinedTextField(
                    value = viewModel.newTaskDescription,
                    onValueChange = { viewModel.newTaskDescription = it },
                    label = { Text("Description") },
                    modifier = Modifier.fillMaxWidth()
                )

                Spacer(modifier = Modifier.height(8.dp))

                // Ici, tu pourrais intégrer un calendrier pour sélectionner la date
                // Utilise un `DatePicker` ou un composant similaire ici pour la date d'échéance.
///*                OutlinedTextField(
//                    value = viewModel.newTaskDueDate?.toString() ?: "Sélectionner une date",
//                    onValueChange = { },
//                    label = { Text("Date d'échéance") },
//                    modifier = Modifier.fillMaxWidth().clickable {
//                        // Logique pour ouvrir un sélecteur de date
//
//                    }
//                )*/

                Spacer(modifier = Modifier.height(8.dp))

                Row(horizontalArrangement = Arrangement.SpaceBetween) {
                    Button(onClick = onClose) {
                        Text("Annuler")
                    }
                    Button(onClick = onAdd) {
                        Text("Ajouter")
                    }
                }
            }
        }
    }
}

@Composable
fun TaskItem(task: Task, onToggleComplete: () -> Unit, onToggleImportant: () -> Unit) {
    Card(
        modifier = Modifier
            .fillMaxWidth() // Remplir la largeur disponible
            .padding(8.dp), // Ajouter de l'espace autour de la carte
        elevation = 4.dp // Ombre de la carte pour effet visuel
    ) {
        Column(modifier = Modifier.padding(16.dp)) {
            // Titre de la tâche
            Text(
                text = task.title,
                style = MaterialTheme.typography.h6,
                modifier = Modifier.padding(bottom = 4.dp)
            )

            // Description de la tâche
            Text(
                text = task.description,
                style = MaterialTheme.typography.body2,
                modifier = Modifier.padding(bottom = 4.dp)
            )

            // Date d'échéance de la tâche
//            Text(
//                text = "Échéance: ${task.dueDate}",
//                style = MaterialTheme.typography.body2,
//                modifier = Modifier.padding(bottom = 4.dp)
//            )

            // Date de création de la tâche
            Text(
                text = "Créée: ${task.createdAt}",
                style = MaterialTheme.typography.body2
            )

            Row(
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                Text(
                    text = if (task.isImportant) "⭐ Importante" else "Tâche ordinaire",
                    style = MaterialTheme.typography.body2
                )
                Text(
                    text = if (task.isCompleted) "✅ Complétée" else "Non complétée",
                    style = MaterialTheme.typography.body2
                )
            }

            Row(
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                modifier = Modifier.fillMaxWidth()
            ) {
                IconButton(onClick = onToggleImportant) {
                    Icon(imageVector = Icons.Default.Star, contentDescription = "Toggle Important")
                }
                IconButton(onClick = onToggleComplete) {
                    Icon(imageVector = Icons.Default.CheckCircle, contentDescription = "Toggle Complete")
                }
            }
        }
    }
}