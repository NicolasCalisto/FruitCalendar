package com.example.FruitCalendar.repository

import com.example.FruitCalendar.model.Fruits
import org.springframework.data.jpa.repository.JpaRepository
import org.springframework.data.repository.query.Param
import org.springframework.stereotype.Repository

@Repository
interface FruitRepository : JpaRepository<Fruits, Long> {
    fun getFruitById(@Param("id") id: Int): Fruits
}
