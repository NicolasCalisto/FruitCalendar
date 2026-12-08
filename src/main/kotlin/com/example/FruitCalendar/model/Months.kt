package com.example.FruitCalendar.model

import jakarta.persistence.*

@Entity
data class Months(
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    var id: Int = 0,
    var name: String = "",
    @ManyToOne
    @JoinColumn(name = "season_id", nullable = false)
    val season: Season = Season()
)
