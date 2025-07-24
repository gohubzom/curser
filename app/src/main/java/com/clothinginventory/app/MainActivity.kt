package com.clothinginventory.app

import android.content.Intent
import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import com.google.android.material.textfield.TextInputEditText
import com.google.android.material.button.MaterialButton

class MainActivity : AppCompatActivity() {
    
    private lateinit var etQuantity: TextInputEditText
    private lateinit var etNumber1: TextInputEditText
    private lateinit var etNumber2: TextInputEditText
    private lateinit var etNumber3: TextInputEditText
    private lateinit var etNumber4: TextInputEditText
    private lateinit var etSizeXS: TextInputEditText
    private lateinit var etSizeS: TextInputEditText
    private lateinit var etSizeM: TextInputEditText
    private lateinit var etSizeL: TextInputEditText
    private lateinit var etSizeXL: TextInputEditText
    private lateinit var etSizeXXL: TextInputEditText
    private lateinit var btnSend: MaterialButton
    
    private var clothingData = ClothingData()
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        
        initViews()
        setupClickListeners()
        loadSavedData()
    }
    
    private fun initViews() {
        etQuantity = findViewById(R.id.etQuantity)
        etNumber1 = findViewById(R.id.etNumber1)
        etNumber2 = findViewById(R.id.etNumber2)
        etNumber3 = findViewById(R.id.etNumber3)
        etNumber4 = findViewById(R.id.etNumber4)
        etSizeXS = findViewById(R.id.etSizeXS)
        etSizeS = findViewById(R.id.etSizeS)
        etSizeM = findViewById(R.id.etSizeM)
        etSizeL = findViewById(R.id.etSizeL)
        etSizeXL = findViewById(R.id.etSizeXL)
        etSizeXXL = findViewById(R.id.etSizeXXL)
        btnSend = findViewById(R.id.btnSend)
    }
    
    private fun setupClickListeners() {
        btnSend.setOnClickListener {
            if (validateAndSaveData()) {
                val intent = Intent(this, SummaryActivity::class.java)
                intent.putExtra("clothing_data", clothingData)
                startActivity(intent)
            }
        }
    }
    
    private fun validateAndSaveData(): Boolean {
        try {
            // Get quantity
            val quantityText = etQuantity.text.toString()
            clothingData.quantity = if (quantityText.isNotEmpty()) quantityText.toInt() else 0
            
            // Get numbers
            val number1Text = etNumber1.text.toString()
            clothingData.number1 = if (number1Text.isNotEmpty()) number1Text.toInt() else 0
            
            val number2Text = etNumber2.text.toString()
            clothingData.number2 = if (number2Text.isNotEmpty()) number2Text.toInt() else 0
            
            val number3Text = etNumber3.text.toString()
            clothingData.number3 = if (number3Text.isNotEmpty()) number3Text.toInt() else 0
            
            val number4Text = etNumber4.text.toString()
            clothingData.number4 = if (number4Text.isNotEmpty()) number4Text.toInt() else 0
            
            // Get sizes
            val sizeXSText = etSizeXS.text.toString()
            clothingData.sizeXS = if (sizeXSText.isNotEmpty()) sizeXSText.toInt() else 0
            
            val sizeSText = etSizeS.text.toString()
            clothingData.sizeS = if (sizeSText.isNotEmpty()) sizeSText.toInt() else 0
            
            val sizeMText = etSizeM.text.toString()
            clothingData.sizeM = if (sizeMText.isNotEmpty()) sizeMText.toInt() else 0
            
            val sizeLText = etSizeL.text.toString()
            clothingData.sizeL = if (sizeLText.isNotEmpty()) sizeLText.toInt() else 0
            
            val sizeXLText = etSizeXL.text.toString()
            clothingData.sizeXL = if (sizeXLText.isNotEmpty()) sizeXLText.toInt() else 0
            
            val sizeXXLText = etSizeXXL.text.toString()
            clothingData.sizeXXL = if (sizeXXLText.isNotEmpty()) sizeXXLText.toInt() else 0
            
            // Validate that at least one field has data
            if (clothingData.quantity == 0 && clothingData.getTotalPieces() == 0 && 
                clothingData.number1 == 0 && clothingData.number2 == 0 && 
                clothingData.number3 == 0 && clothingData.number4 == 0) {
                Toast.makeText(this, "يرجى إدخال بيانات واحدة على الأقل", Toast.LENGTH_SHORT).show()
                return false
            }
            
            // Save data to SharedPreferences
            saveDataToPreferences()
            
            return true
            
        } catch (e: NumberFormatException) {
            Toast.makeText(this, "يرجى إدخال أرقام صحيحة فقط", Toast.LENGTH_SHORT).show()
            return false
        }
    }
    
    private fun saveDataToPreferences() {
        val sharedPref = getSharedPreferences("clothing_inventory", MODE_PRIVATE)
        with(sharedPref.edit()) {
            putInt("quantity", clothingData.quantity)
            putInt("number1", clothingData.number1)
            putInt("number2", clothingData.number2)
            putInt("number3", clothingData.number3)
            putInt("number4", clothingData.number4)
            putInt("sizeXS", clothingData.sizeXS)
            putInt("sizeS", clothingData.sizeS)
            putInt("sizeM", clothingData.sizeM)
            putInt("sizeL", clothingData.sizeL)
            putInt("sizeXL", clothingData.sizeXL)
            putInt("sizeXXL", clothingData.sizeXXL)
            apply()
        }
    }
    
    private fun loadSavedData() {
        val sharedPref = getSharedPreferences("clothing_inventory", MODE_PRIVATE)
        
        clothingData.quantity = sharedPref.getInt("quantity", 0)
        clothingData.number1 = sharedPref.getInt("number1", 0)
        clothingData.number2 = sharedPref.getInt("number2", 0)
        clothingData.number3 = sharedPref.getInt("number3", 0)
        clothingData.number4 = sharedPref.getInt("number4", 0)
        clothingData.sizeXS = sharedPref.getInt("sizeXS", 0)
        clothingData.sizeS = sharedPref.getInt("sizeS", 0)
        clothingData.sizeM = sharedPref.getInt("sizeM", 0)
        clothingData.sizeL = sharedPref.getInt("sizeL", 0)
        clothingData.sizeXL = sharedPref.getInt("sizeXL", 0)
        clothingData.sizeXXL = sharedPref.getInt("sizeXXL", 0)
        
        // Populate fields with saved data if available
        if (clothingData.quantity > 0) etQuantity.setText(clothingData.quantity.toString())
        if (clothingData.number1 > 0) etNumber1.setText(clothingData.number1.toString())
        if (clothingData.number2 > 0) etNumber2.setText(clothingData.number2.toString())
        if (clothingData.number3 > 0) etNumber3.setText(clothingData.number3.toString())
        if (clothingData.number4 > 0) etNumber4.setText(clothingData.number4.toString())
        if (clothingData.sizeXS > 0) etSizeXS.setText(clothingData.sizeXS.toString())
        if (clothingData.sizeS > 0) etSizeS.setText(clothingData.sizeS.toString())
        if (clothingData.sizeM > 0) etSizeM.setText(clothingData.sizeM.toString())
        if (clothingData.sizeL > 0) etSizeL.setText(clothingData.sizeL.toString())
        if (clothingData.sizeXL > 0) etSizeXL.setText(clothingData.sizeXL.toString())
        if (clothingData.sizeXXL > 0) etSizeXXL.setText(clothingData.sizeXXL.toString())
    }
    
    override fun onResume() {
        super.onResume()
        // Reload data when returning from summary activity
        loadSavedData()
    }
}