package com.clothinginventory

import android.content.Context
import android.content.SharedPreferences
import com.google.gson.Gson
import com.google.gson.reflect.TypeToken

class DataManager(context: Context) {
    
    private val sharedPreferences: SharedPreferences = 
        context.getSharedPreferences("clothing_inventory", Context.MODE_PRIVATE)
    private val gson = Gson()
    
    companion object {
        private const val KEY_CLOTHING_DATA_LIST = "clothing_data_list"
    }
    
    fun saveClothingData(clothingData: ClothingData) {
        val currentList = getAllClothingData().toMutableList()
        currentList.add(clothingData)
        
        val json = gson.toJson(currentList)
        sharedPreferences.edit()
            .putString(KEY_CLOTHING_DATA_LIST, json)
            .apply()
    }
    
    fun getAllClothingData(): List<ClothingData> {
        val json = sharedPreferences.getString(KEY_CLOTHING_DATA_LIST, null)
        return if (json != null) {
            val type = object : TypeToken<List<ClothingData>>() {}.type
            gson.fromJson(json, type) ?: emptyList()
        } else {
            emptyList()
        }
    }
    
    fun getTotalSummary(): Map<String, Int> {
        val allData = getAllClothingData()
        val summary = mutableMapOf<String, Int>()
        
        val sizeNames = listOf("XS", "S", "M", "L", "XL", "XXL")
        sizeNames.forEach { size ->
            summary[size] = allData.sumOf { it.getSizeCount(size) }
        }
        
        return summary
    }
    
    fun getTotalPieces(): Int {
        return getAllClothingData().sumOf { it.getTotalPieces() }
    }
    
    fun clearAllData() {
        sharedPreferences.edit()
            .remove(KEY_CLOTHING_DATA_LIST)
            .apply()
    }
}