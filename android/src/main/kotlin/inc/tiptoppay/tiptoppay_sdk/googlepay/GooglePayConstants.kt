package inc.tiptoppay.tiptoppay_sdk.googlepay

import com.google.android.gms.wallet.WalletConstants

object GooglePayConstants {
    
    const val PAYMENT_GATEWAY_TOKENIZATION_NAME = "tiptoppay"

    val SUPPORTED_NETWORKS = listOf("MASTERCARD", "VISA")

    val SUPPORTED_METHODS = listOf("PAN_ONLY", "CRYPTOGRAM_3DS")

}