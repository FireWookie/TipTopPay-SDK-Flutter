
import 'package:tiptoppay_sdk/common/cryptogram.dart';
import 'package:tiptoppay_sdk/common/three_ds_response.dart';

import 'tiptoppay_sdk_platform_interface.dart';

class TipTopPaySdk {

  static Future<bool> isValidNumber(String cardNumber) {
    return TiptoppaySdkPlatform.instance.isValidNumber(cardNumber);
  }

  static Future<bool> isValidExpiryDate(String expiryDate) {
    return TiptoppaySdkPlatform.instance.isValidExpiryDate(expiryDate);
  }

  static Future<Cryptogram?> cardCryptogram(String cardNumber, String cardDate, String cardCVC, String publicId) {
    return TiptoppaySdkPlatform.instance.cardCryptogram(cardNumber, cardDate, cardCVC, publicId);
  }

  static Future<Cryptogram?> createHexPacketFromData(String cardNumber, String cardDate, String cardCVC, String publicId, String apiUrl) {
    return TiptoppaySdkPlatform.instance.createHexPacketFromData(cardNumber, cardDate, cardCVC, publicId, apiUrl);
  }

  static Future<ThreeDsResponse?> show3ds(String acsUrl, String transactionId, String paReq) {
    return TiptoppaySdkPlatform.instance.show3ds(acsUrl, transactionId, paReq);
  }
}
