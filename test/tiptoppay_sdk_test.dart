import 'package:flutter_test/flutter_test.dart';
import 'package:tiptoppay_sdk/common/cryptogram.dart';
import 'package:tiptoppay_sdk/common/three_ds_response.dart';
import 'package:tiptoppay_sdk/tiptoppay_sdk.dart';
import 'package:tiptoppay_sdk/tiptoppay_sdk_platform_interface.dart';
import 'package:tiptoppay_sdk/tiptoppay_sdk_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockTiptoppaySdkPlatform
    with MockPlatformInterfaceMixin
    implements TiptoppaySdkPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<Cryptogram?> cardCryptogram(String cardNumber, String cardDate, String cardCVC, String publicId) {
    // TODO: implement cardCryptogram
    throw UnimplementedError();
  }

  @override
  Future<bool> isValidExpiryDate(String expiryDate) {
    // TODO: implement isValidExpiryDate
    throw UnimplementedError();
  }

  @override
  Future<bool> isValidNumber(String cardNumber) {
    // TODO: implement isValidNumber
    throw UnimplementedError();
  }

  @override
  Future<ThreeDsResponse?> show3ds(String acsUrl, String transactionId, String paReq) {
    // TODO: implement show3ds
    throw UnimplementedError();
  }
}

void main() {
  final TiptoppaySdkPlatform initialPlatform = TiptoppaySdkPlatform.instance;

  test('$MethodChannelTiptoppaySdk is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelTiptoppaySdk>());
  });
}
