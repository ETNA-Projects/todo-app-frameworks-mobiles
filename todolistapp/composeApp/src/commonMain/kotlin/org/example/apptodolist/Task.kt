package org.example.apptodolist

import kotlinx.datetime.Instant
import kotlinx.datetime.LocalDateTime

data class Task(
    val id: Int,
    val title: String,
    val description: String,
    val isCompleted: Boolean = false,
    val isImportant: Boolean = false,
    //val dueDate: LocalDateTime,
    val createdAt: Instant
)