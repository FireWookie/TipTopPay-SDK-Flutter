import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:tiptoppay_sdk/common/cryptogram.dart';
import 'package:tiptoppay_sdk/common/three_ds_response.dart';

import 'tiptoppay_sdk_method_channel.dart';

abstract class TiptoppaySdkPlatform extends PlatformInterface {
  /// Constructs a TiptoppaySdkPlatform.
  TiptoppaySdkPlatform() : super(token: _token);

  static final Object _token = Object();

  static TiptoppaySdkPlatform _instance = MethodChannelTiptoppaySdk();

  /// The default instance of [TiptoppaySdkPlatform] to use.
  ///
  /// Defaults to [MethodChannelTiptoppaySdk].
  static TiptoppaySdkPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [TiptoppaySdkPlatform] when
  /// they register themselves.
  static set instance(TiptoppaySdkPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<bool> isValidNumber(String cardNumber) {
    throw UnimplementedError('isValidNumber(cardNumber) has not been implemented.');
  }

  Future<bool> isValidExpiryDate(String expiryDate) {
    throw UnimplementedError('isValidExpiryDate(expiryDate) has not been implemented.');
  }

  Future<Cryptogram?> cardCryptogram(String cardNumber, String cardDate, String cardCVC, String publicId) {
    throw UnimplementedError('cardCryptogram(cardNumber, cardDate, cardCVC, publicId) has not been implemented.');
  }

  Future<Cryptogram?> createHexPacketFromData(String cardNumber, String cardDate, String cardCVC, String publicId, String apiUrl) {
    throw UnimplementedError('createHexPacketFromData(cardNumber, cardDate, cardCVC, publicId, apiUrl) has not been implemented.');
  }

  Future<ThreeDsResponse?> show3ds(String acsUrl, String transactionId, String paReq) {
    throw UnimplementedError('show3ds(acsUrl, transactionId, paReq) has not been implemented.');
  }
}
