import 'package:dio/dio.dart';

class DioClient {
  static const _baseUrl = 'https://newsapi.org/v2';
  static final _options = BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
    headers: {'Content-Type': 'application/json'},
    queryParameters: {'apiKey': 'e9d96d3b87054faaa0640dbad3b8e8c7'},
  );

  final _dio = Dio(_options);

  Dio get gateway => _dio;
}
