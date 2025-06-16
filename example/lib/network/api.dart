import 'dart:convert';

import 'package:tiptoppay_sdk_example/constants.dart';
import 'package:tiptoppay_sdk_example/models/transaction.dart';
import 'package:tiptoppay_sdk_example/network/network.dart';
import 'package:tiptoppay_sdk_example/network/pay_request.dart';
import 'package:tiptoppay_sdk_example/network/post_3ds_request.dart';
import 'package:tiptoppay_sdk_example/network/urls.dart';

class Api {
  final _network = Network(Url.apiUrl);

  final String basicAuth = 'Basic ' + base64.encode(utf8.encode(Constants.MERCHANT_PUBLIC_ID + ':' + Constants.MERCHANT_SECRET_KEY));

  //final String basicAuth = 'Basic ' + Constants.MERCHANT_PUBLIC_ID + ':' + Constants.MERCHANT_SECRET_KEY;

  Future<Transaction> auth(String cardCryptogramPacket, String amount) async {
    final request = PayRequest(
      amount: "10",
      currency: "KZT",
      name: "Alex",
      cardCryptogramPacket: cardCryptogramPacket,
      invoiceId: "1122",
      description: "Оплата товаров",
      accountId: "123",
      jsonData: "{\"age\":27,\"name\":\"Ivan\",\"phone\":\"+79998881122\"}",
    );

    final response = await _network.post(
      Url.authUrl,
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: request.toJson(), query: {'publicId': Constants.MERCHANT_PUBLIC_ID},
    );

    return Transaction.fromJson(response.data);
  }

  Future<Transaction> charge(String cardCryptogramPacket, String amount) async {
    final request = PayRequest(
      amount: "10",
      currency: "KZT",
      name: "Alex",
      cardCryptogramPacket: cardCryptogramPacket,
      invoiceId: "1122",
      description: "Оплата товаров",
      accountId: "123",
      jsonData: "{\"age\":27,\"name\":\"Ivan\",\"phone\":\"+79998881122\"}",
    );

    final response = await _network.post(
      Url.chargeUrl,
      headers: {'Content-Type': 'application/json; charset=utf-8'},
      body: request.toJson(), query: {'publicId': Constants.MERCHANT_PUBLIC_ID},
    );

    return Transaction.fromJson(response.data);
  }

  Future<Transaction> post3ds(String transactionId, String paRes) async {
    final request = Post3dsRequest(transactionId, paRes);

    final response = await _network.post(
      Url.post3ds,
      headers: {'Content-Type': 'application/json; charset=utf-8', 'Authorization': basicAuth},
      body: request.toJson(), query: {'publicId': Constants.MERCHANT_PUBLIC_ID},
    );

    return Transaction.fromJson(response.data);
  }
}
