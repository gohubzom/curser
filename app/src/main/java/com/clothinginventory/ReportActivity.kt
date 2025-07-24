package com.clothinginventory

import android.os.Bundle
import android.view.View
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import com.google.android.material.card.MaterialCardView
import com.clothinginventory.databinding.ActivityReportBinding

class ReportActivity : AppCompatActivity() {
    
    private lateinit var binding: ActivityReportBinding
    private lateinit var dataManager: DataManager
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityReportBinding.inflate(layoutInflater)
        setContentView(binding.root)
        
        dataManager = DataManager(this)
        
        setupToolbar()
        setupBackButton()
        loadReportData()
    }
    
    private fun setupToolbar() {
        binding.toolbar.setNavigationOnClickListener {
            finish()
        }
    }
    
    private fun setupBackButton() {
        binding.btnBack.setOnClickListener {
            finish()
        }
    }
    
    private fun loadReportData() {
        val totalPieces = dataManager.getTotalPieces()
        val totalSummary = dataManager.getTotalSummary()
        val allClothingData = dataManager.getAllClothingData()
        
        // Update total pieces
        binding.tvTotalPieces.text = "إجمالي القطع: $totalPieces"
        
        // Display sizes summary
        displaySizesSummary(totalSummary)
        
        // Display numbers from latest entry
        displayNumbers(allClothingData)
    }
    
    private fun displaySizesSummary(summary: Map<String, Int>) {
        binding.sizesReportContainer.removeAllViews()
        
        val sizeNames = listOf("XS", "S", "M", "L", "XL", "XXL")
        val colors = listOf(
            ContextCompat.getColor(this, R.color.blue_500),
            ContextCompat.getColor(this, R.color.teal_200),
            ContextCompat.getColor(this, R.color.blue_700),
            ContextCompat.getColor(this, R.color.teal_700),
            ContextCompat.getColor(this, R.color.blue_500),
            ContextCompat.getColor(this, R.color.gray_600)
        )
        
        sizeNames.forEachIndexed { index, size ->
            val count = summary[size] ?: 0
            if (count > 0) {
                val cardView = createSizeCard(size, count, colors[index])
                binding.sizesReportContainer.addView(cardView)
            }
        }
        
        if (summary.values.all { it == 0 }) {
            val noDataCard = createNoDataCard()
            binding.sizesReportContainer.addView(noDataCard)
        }
    }
    
    private fun createSizeCard(size: String, count: Int, color: Int): MaterialCardView {
        val cardView = MaterialCardView(this).apply {
            layoutParams = android.widget.LinearLayout.LayoutParams(
                android.widget.LinearLayout.LayoutParams.MATCH_PARENT,
                android.widget.LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply {
                bottomMargin = 16
            }
            radius = 8f
            cardElevation = 4f
            setCardBackgroundColor(color)
        }
        
        val linearLayout = android.widget.LinearLayout(this).apply {
            orientation = android.widget.LinearLayout.HORIZONTAL
            setPadding(48, 32, 48, 32)
        }
        
        val sizeTextView = android.widget.TextView(this).apply {
            text = size
            textSize = 24f
            setTextColor(ContextCompat.getColor(this@ReportActivity, R.color.white))
            typeface = android.graphics.Typeface.DEFAULT_BOLD
            layoutParams = android.widget.LinearLayout.LayoutParams(
                0, android.widget.LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply {
                weight = 1f
            }
        }
        
        val countTextView = android.widget.TextView(this).apply {
            text = "$count قطعة"
            textSize = 20f
            setTextColor(ContextCompat.getColor(this@ReportActivity, R.color.white))
            gravity = android.view.Gravity.END
        }
        
        linearLayout.addView(sizeTextView)
        linearLayout.addView(countTextView)
        cardView.addView(linearLayout)
        
        return cardView
    }
    
    private fun createNoDataCard(): MaterialCardView {
        val cardView = MaterialCardView(this).apply {
            layoutParams = android.widget.LinearLayout.LayoutParams(
                android.widget.LinearLayout.LayoutParams.MATCH_PARENT,
                android.widget.LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply {
                bottomMargin = 16
            }
            radius = 8f
            cardElevation = 4f
        }
        
        val textView = android.widget.TextView(this).apply {
            text = "لا توجد بيانات محفوظة"
            textSize = 18f
            setTextColor(ContextCompat.getColor(this@ReportActivity, R.color.gray_600))
            setPadding(32, 32, 32, 32)
            gravity = android.view.Gravity.CENTER
        }
        
        cardView.addView(textView)
        return cardView
    }
    
    private fun displayNumbers(allClothingData: List<ClothingData>) {
        if (allClothingData.isNotEmpty()) {
            val latestData = allClothingData.last()
            val numbersText = if (latestData.numbers.isNotEmpty()) {
                latestData.numbers.joinToString(", ")
            } else {
                "لا توجد أرقام مدخلة"
            }
            binding.tvNumbers.text = numbersText
        } else {
            binding.tvNumbers.text = "لا توجد بيانات محفوظة"
        }
    }
}