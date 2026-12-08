package com.example.FruitCalendar.repository

import FruitsFilterRequest
import com.example.FruitCalendar.model.FruitHarvest
import org.springframework.data.jpa.repository.JpaRepository
import org.springframework.data.jpa.repository.Query
import org.springframework.data.repository.query.Param
import java.util.*

interface FruitHarvestRepository : JpaRepository<FruitHarvest, Long> {
    @Query("""
        SELECT fh FROM FruitHarvest fh
        WHERE (:#{#filter.fruitHarvestId} IS NULL OR (fh.id) = (:#{#filter.fruitHarvestId}))
            AND (:#{#filter.fruitName} IS NULL OR UPPER(fh.fruits.name) LIKE UPPER(CONCAT('%', :#{#filter.fruitName}, '%')))
            AND (:#{#filter.seasonId} IS NULL OR (fh.month.season.id) = (:#{#filter.seasonId}))
            AND (:#{#filter.monthId} IS NULL OR (fh.month.id) = (:#{#filter.monthId}))
            AND (:#{#filter.regionId} IS NULL OR (fh.region.id) = (:#{#filter.regionId}))
            AND (:#{#filter.isPeak} IS NULL OR fh.isPeak = :#{#filter.isPeak})
    """)
    fun findByFilter(@Param("filter") filter: FruitsFilterRequest?): List<FruitHarvest>

    @Query("""
        SELECT fh FROM FruitHarvest fh
        WHERE (:#{#id} IS NULL OR (fh.id) = (:#{#id}))
    """)
    fun getFruitById(@Param("id") id: UUID): FruitHarvest

}
