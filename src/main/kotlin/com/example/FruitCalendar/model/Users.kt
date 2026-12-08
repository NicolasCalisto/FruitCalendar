package com.example.FruitCalendar.model

import jakarta.persistence.*
import java.util.*

data class Users(
    @Id @GeneratedValue(strategy = GenerationType.UUID)
    val id: UUID = UUID.randomUUID(),
    val name: String,
    val email: String,
    val passwordHash: String,
)
