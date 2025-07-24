package com.clothinginventory.app

import android.os.Bundle
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import com.google.android.material.button.MaterialButton

class SummaryActivity : AppCompatActivity() {
    
    private lateinit var tvTotalPieces: TextView
    private lateinit var tvNumber1: TextView
    private lateinit var tvNumber2: TextView
    private lateinit var tvNumber3: TextView
    private lateinit var tvNumber4: TextView
    private lateinit var tvSizeXS: TextView
    private lateinit var tvSizeS: TextView
    private lateinit var tvSizeM: TextView
    private lateinit var tvSizeL: TextView
    private lateinit var tvSizeXL: TextView
    private lateinit var tvSizeXXL: TextView
    private lateinit var btnBack: MaterialButton
    private lateinit var btnClear: MaterialButton
    
    private var clothingData: ClothingData? = null
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_summary)
        
        initViews()
        loadData()
        setupClickListeners()
        displayData()
    }
    
    private fun initViews() {
        tvTotalPieces = findViewById(R.id.tvTotalPieces)
        tvNumber1 = findViewById(R.id.tvNumber1)
        tvNumber2 = findViewById(R.id.tvNumber2)
        tvNumber3 = findViewById(R.id.tvNumber3)
        tvNumber4 = findViewById(R.id.tvNumber4)
        tvSizeXS = findViewById(R.id.tvSizeXS)
        tvSizeS = findViewById(R.id.tvSizeS)
        tvSizeM = findViewById(R.id.tvSizeM)
        tvSizeL = findViewById(R.id.tvSizeL)
        tvSizeXL = findViewById(R.id.tvSizeXL)
        tvSizeXXL = findViewById(R.id.tvSizeXXL)
        btnBack = findViewById(R.id.btnBack)
        btnClear = findViewById(R.id.btnClear)
    }
    
    private fun loadData() {
        clothingData = intent.getParcelableExtra("clothing_data")
        
        // If no data passed, load from SharedPreferences
        if (clothingData == null) {
            loadDataFromPreferences()
        }
    }
    
    private fun loadDataFromPreferences() {
        val sharedPref = getSharedPreferences("clothing_inventory", MODE_PRIVATE)
        
        clothingData = ClothingData(
            quantity = sharedPref.getInt("quantity", 0),
            number1 = sharedPref.getInt("number1", 0),
            number2 = sharedPref.getInt("number2", 0),
            number3 = sharedPref.getInt("number3", 0),
            number4 = sharedPref.getInt("number4", 0),
            sizeXS = sharedPref.getInt("sizeXS", 0),
            sizeS = sharedPref.getInt("sizeS", 0),
            sizeM = sharedPref.getInt("sizeM", 0),
            sizeL = sharedPref.getInt("sizeL", 0),
            sizeXL = sharedPref.getInt("sizeXL", 0),
            sizeXXL = sharedPref.getInt("sizeXXL", 0)
        )
    }
    
    private fun setupClickListeners() {
        btnBack.setOnClickListener {
            finish()
        }
        
        btnClear.setOnClickListener {
            showClearConfirmationDialog()
        }
    }
    
    private fun displayData() {
        clothingData?.let { data ->
            // Display total pieces
            tvTotalPieces.text = data.getTotalPieces().toString()
            
            // Display numbers
            tvNumber1.text = data.number1.toString()
            tvNumber2.text = data.number2.toString()
            tvNumber3.text = data.number3.toString()
            tvNumber4.text = data.number4.toString()
            
            // Display sizes
            tvSizeXS.text = data.sizeXS.toString()
            tvSizeS.text = data.sizeS.toString()
            tvSizeM.text = data.sizeM.toString()
            tvSizeL.text = data.sizeL.toString()
            tvSizeXL.text = data.sizeXL.toString()
            tvSizeXXL.text = data.sizeXXL.toString()
        }
    }
    
    private fun showClearConfirmationDialog() {
        val builder = AlertDialog.Builder(this)
        builder.setTitle("تأكيد المسح")
        builder.setMessage("هل أنت متأكد من أنك تريد مسح جميع البيانات؟")
        
        builder.setPositiveButton("نعم") { _, _ ->
            clearAllData()
        }
        
        builder.setNegativeButton("إلغاء") { dialog, _ ->
            dialog.dismiss()
        }
        
        val dialog = builder.create()
        dialog.show()
    }
    
    private fun clearAllData() {
        // Clear SharedPreferences
        val sharedPref = getSharedPreferences("clothing_inventory", MODE_PRIVATE)
        with(sharedPref.edit()) {
            clear()
            apply()
        }
        
        // Clear current data
        clothingData?.clear()
        
        // Update display
        displayData()
        
        Toast.makeText(this, "تم مسح جميع البيانات بنجاح", Toast.LENGTH_SHORT).show()
    }
    
    override fun onResume() {
        super.onResume()
        // Refresh data when returning to this activity
        loadDataFromPreferences()
        displayData()
    }
}