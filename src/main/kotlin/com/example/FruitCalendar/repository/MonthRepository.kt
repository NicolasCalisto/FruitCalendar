package com.example.FruitCalendar.repository

import com.example.FruitCalendar.model.Month
import org.springframework.data.jpa.repository.JpaRepository
import org.springframework.stereotype.Repository

@Repository
interface MonthRepository : JpaRepository<Month, Long>
