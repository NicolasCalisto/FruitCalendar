package com.example.FruitCalendar.model.request

class CreateFruitRequest (
    val fruitName: String,
    val description: String,
    val nutritionFacts: String,
    val image: String,
    val monthId: Int,
    val regionId: Int,
    val isPeak: Boolean,
)
