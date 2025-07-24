package com.clothinginventory

import android.content.Intent
import android.os.Bundle
import android.text.Editable
import android.text.TextWatcher
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import com.google.android.material.textfield.TextInputEditText
import com.google.android.material.textfield.TextInputLayout
import com.clothinginventory.databinding.ActivityMainBinding

class MainActivity : AppCompatActivity() {
    
    private lateinit var binding: ActivityMainBinding
    private lateinit var dataManager: DataManager
    private val numberInputs = mutableListOf<TextInputEditText>()
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityMainBinding.inflate(layoutInflater)
        setContentView(binding.root)
        
        dataManager = DataManager(this)
        
        setupQuantityListener()
        setupSendButton()
    }
    
    private fun setupQuantityListener() {
        binding.etQuantity.addTextChangedListener(object : TextWatcher {
            override fun beforeTextChanged(s: CharSequence?, start: Int, count: Int, after: Int) {}
            
            override fun onTextChanged(s: CharSequence?, start: Int, before: Int, count: Int) {}
            
            override fun afterTextChanged(s: Editable?) {
                val quantity = s?.toString()?.toIntOrNull() ?: 0
                updateNumberInputs(quantity)
            }
        })
    }
    
    private fun updateNumberInputs(quantity: Int) {
        binding.numbersContainer.removeAllViews()
        numberInputs.clear()
        
        for (i in 1..quantity) {
            val textInputLayout = TextInputLayout(this).apply {
                hint = "رقم $i"
                layoutParams = android.widget.LinearLayout.LayoutParams(
                    android.widget.LinearLayout.LayoutParams.MATCH_PARENT,
                    android.widget.LinearLayout.LayoutParams.WRAP_CONTENT
                ).apply {
                    bottomMargin = 16
                }
                setStyle(com.google.android.material.R.style.Widget_MaterialComponents_TextInputLayout_OutlinedBox)
            }
            
            val editText = TextInputEditText(this).apply {
                hint = getString(R.string.number_hint)
            }
            
            textInputLayout.addView(editText)
            binding.numbersContainer.addView(textInputLayout)
            numberInputs.add(editText)
        }
    }
    
    private fun setupSendButton() {
        binding.btnSend.setOnClickListener {
            if (validateInputs()) {
                saveData()
                navigateToReport()
            }
        }
    }
    
    private fun validateInputs(): Boolean {
        val quantity = binding.etQuantity.text?.toString()?.toIntOrNull()
        
        if (quantity == null || quantity <= 0) {
            Toast.makeText(this, getString(R.string.please_fill_quantity), Toast.LENGTH_SHORT).show()
            return false
        }
        
        val sizesNotEmpty = binding.etSizeXS.text?.toString()?.isNotEmpty() == true ||
                binding.etSizeS.text?.toString()?.isNotEmpty() == true ||
                binding.etSizeM.text?.toString()?.isNotEmpty() == true ||
                binding.etSizeL.text?.toString()?.isNotEmpty() == true ||
                binding.etSizeXL.text?.toString()?.isNotEmpty() == true ||
                binding.etSizeXXL.text?.toString()?.isNotEmpty() == true
        
        if (!sizesNotEmpty) {
            Toast.makeText(this, getString(R.string.please_fill_sizes), Toast.LENGTH_SHORT).show()
            return false
        }
        
        return true
    }
    
    private fun saveData() {
        val quantity = binding.etQuantity.text?.toString()?.toIntOrNull() ?: 0
        
        val numbers = numberInputs.map { it.text?.toString() ?: "" }
            .filter { it.isNotEmpty() }
        
        val sizes = mutableMapOf<String, Int>()
        
        binding.etSizeXS.text?.toString()?.toIntOrNull()?.let { if (it > 0) sizes["XS"] = it }
        binding.etSizeS.text?.toString()?.toIntOrNull()?.let { if (it > 0) sizes["S"] = it }
        binding.etSizeM.text?.toString()?.toIntOrNull()?.let { if (it > 0) sizes["M"] = it }
        binding.etSizeL.text?.toString()?.toIntOrNull()?.let { if (it > 0) sizes["L"] = it }
        binding.etSizeXL.text?.toString()?.toIntOrNull()?.let { if (it > 0) sizes["XL"] = it }
        binding.etSizeXXL.text?.toString()?.toIntOrNull()?.let { if (it > 0) sizes["XXL"] = it }
        
        val clothingData = ClothingData(
            quantity = quantity,
            numbers = numbers,
            sizes = sizes
        )
        
        dataManager.saveClothingData(clothingData)
        Toast.makeText(this, getString(R.string.data_saved), Toast.LENGTH_SHORT).show()
    }
    
    private fun navigateToReport() {
        val intent = Intent(this, ReportActivity::class.java)
        startActivity(intent)
    }
}