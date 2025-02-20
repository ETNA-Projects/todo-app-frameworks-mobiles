package org.example.apptodolist

interface Platform {
    val name: String
}

expect fun getPlatform(): Platform