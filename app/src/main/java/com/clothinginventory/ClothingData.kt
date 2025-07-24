package com.clothinginventory

data class ClothingData(
    val quantity: Int = 0,
    val numbers: List<String> = emptyList(),
    val sizes: Map<String, Int> = emptyMap()
) {
    fun getTotalPieces(): Int {
        return sizes.values.sum()
    }
    
    fun getSizeNames(): List<String> {
        return listOf("XS", "S", "M", "L", "XL", "XXL")
    }
    
    fun getSizeCount(size: String): Int {
        return sizes[size] ?: 0
    }
}