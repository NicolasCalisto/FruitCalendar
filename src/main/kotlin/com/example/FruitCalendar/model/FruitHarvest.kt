package com.example.FruitCalendar.model

import jakarta.persistence.*
import java.util.*

@Entity
data class FruitHarvest(
    @Id @GeneratedValue(strategy = GenerationType.UUID)
    val id: UUID = UUID.randomUUID(),
    @ManyToOne
    @JoinColumn(name = "fruit_id", nullable = false)
    val fruits: Fruits = Fruits(),
    @ManyToOne
    @JoinColumn(name = "month_id", nullable = false)
    val month: Months = Months(),
    @ManyToOne
    @JoinColumn(name = "region_id", nullable = false)
    val region: Regions = Regions(),
    val isPeak: Boolean = false
)
