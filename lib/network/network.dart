import 'dart:convert';

import 'package:tiptoppay_sdk/network/public_key.dart';
import 'package:dio/dio.dart' as dio;

class Network {
  final _dio = dio.Dio();

  Network(String url) {
    _initDio(url);
  }

  _initDio(String url) {
    _dio.options
      ..baseUrl = url
      ..connectTimeout = const Duration(seconds: 30)
      ..receiveTimeout = const Duration(seconds: 30)
      ..sendTimeout = const Duration(seconds: 30);

    _dio.interceptors.add(
      dio.LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );
  }

  Future<PublicKey> get(
      String url, {
        required Map<String, dynamic> query,
        required Map<String, String> headers,
      }) async {
    return _dio.get(
      url,
      queryParameters: query,
      options: dio.Options(headers: headers),
    ).then(_toPublicKey);
  }

  PublicKey _toPublicKey(dio.Response r) {
    final response = PublicKey.fromJson(r.data);
    return response;
  }
}