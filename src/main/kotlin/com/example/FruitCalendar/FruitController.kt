package com.example.FruitCalendar

import FruitsFilterRequest
import com.example.FruitCalendar.model.FruitHarvest
import com.example.FruitCalendar.model.Fruits
import com.example.FruitCalendar.model.request.CreateFruitRequest
import com.example.FruitCalendar.service.FruitService
import org.springframework.web.bind.annotation.*
import org.springframework.web.multipart.MultipartFile
import java.util.*

@RestController
class FruitController(private val fruitService: FruitService) {

    //busca todas as frutas com ou sem filtros
    @GetMapping("/search")
    fun searchAll(
        @RequestParam(required = false) filter: FruitsFilterRequest?
    ):List<FruitHarvest> {
        return fruitService.searchFruits(filter)
    }

    //detalhes da fruta ?? acho que pode ser dispensado o search tras esse cara
    @GetMapping("/fruit/{id}")
    fun getFruit(
        @RequestParam(required = true) id: UUID
    ): FruitHarvest {
        return fruitService.getFruitById(id)
    }

    // criar novo registro
    // melhorar para conseguir criar uma fruta, mas com os registros para meses diferentes, informando tbm regioes diferentes
    @PostMapping("/create")
    fun createFruit(@RequestBody request: CreateFruitRequest): FruitHarvest {
        return fruitService.createFruit(request)
    }

    //    adicionar uma imagem a fruta ?? precisa ??
    @PostMapping("/upload-image/{id}")
    fun uploadImage(@PathVariable id: UUID, @RequestParam("file") file: MultipartFile): String {
        TODO()
    }

    //editar um registro
    @PutMapping("/update/{id}")
    fun updateFruit(@PathVariable id: UUID, @RequestBody fruits: Fruits): Fruits {
        return fruitService.updateFruit(id, fruits)
    }

    // salva favoritos do usuário.
    @PostMapping("/user/favorite")
    fun favoriteFruit() { TODO() }

    // deletar um registro
    @DeleteMapping("/delete/{id}")
    fun deleteFruit(@PathVariable id: Long) {
        fruitService.deleteFruit(id)
    }
}
