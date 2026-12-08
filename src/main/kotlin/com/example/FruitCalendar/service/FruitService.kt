package com.example.FruitCalendar.service

import FruitsFilterRequest
import com.example.FruitCalendar.model.FruitHarvest
import com.example.FruitCalendar.model.Fruits
import com.example.FruitCalendar.model.request.CreateFruitRequest
import com.example.FruitCalendar.repository.FruitHarvestRepository
import org.springframework.stereotype.Service
import java.util.*

@Service
class FruitService(
    private val fruitHarvestRepository: FruitHarvestRepository
) {

    fun searchFruits(fruitsFilter: FruitsFilterRequest?): List<FruitHarvest> {
        return fruitHarvestRepository.findByFilter(filter = fruitsFilter)
    }

    fun getFruitById(id: UUID): FruitHarvest {
        return fruitHarvestRepository.getFruitById(id)
    }

    fun createFruit(request: CreateFruitRequest): FruitHarvest {
        val fruitName = request.fruitName
        val fruitExists = searchFruits(fruitName)

        if (fruitExists) {
            error("Fruit is already exists")
        }
        return fruitHarvestRepository.save(request)
    }

    fun updateFruit(id: Long, fruits: Fruits): Fruits {
        // Implementar a lógica para atualizar uma fruta existente no repositório, se necessário
        // Retornar a fruta atualizada
        TODO()
    }

    fun deleteFruit(id: Long) {
        // Implementar a lógica para deletar uma fruta existente no repositório, se necessário
        TODO()
    }
}
