package com.example.FruitCalendar.repository

import com.example.FruitCalendar.model.Season
import org.springframework.data.jpa.repository.JpaRepository
import org.springframework.stereotype.Repository

@Repository
interface SeasonRepository: JpaRepository<Season, Long> {}
