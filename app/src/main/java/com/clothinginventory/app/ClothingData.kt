package com.clothinginventory.app

import android.os.Parcelable
import kotlinx.parcelize.Parcelize

@Parcelize
data class ClothingData(
    var quantity: Int = 0,
    var number1: Int = 0,
    var number2: Int = 0,
    var number3: Int = 0,
    var number4: Int = 0,
    var sizeXS: Int = 0,
    var sizeS: Int = 0,
    var sizeM: Int = 0,
    var sizeL: Int = 0,
    var sizeXL: Int = 0,
    var sizeXXL: Int = 0
) : Parcelable {
    
    fun getTotalPieces(): Int {
        return sizeXS + sizeS + sizeM + sizeL + sizeXL + sizeXXL
    }
    
    fun clear() {
        quantity = 0
        number1 = 0
        number2 = 0
        number3 = 0
        number4 = 0
        sizeXS = 0
        sizeS = 0
        sizeM = 0
        sizeL = 0
        sizeXL = 0
        sizeXXL = 0
    }
}