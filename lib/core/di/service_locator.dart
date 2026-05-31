import 'package:dio/dio.dart';

final dio = Dio(
  BaseOptions(
    baseUrl: "https://newsapi.org/",
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ),
);