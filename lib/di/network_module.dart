import 'package:baraka_mobile_assignment/di/service_locator.dart';
import 'package:dio/dio.dart';

void setup() {
  _setupNetworkClient();
}

void _setupNetworkClient() {
  final dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
    ),
  );

  locator.registerSingleton<Dio>(dio);
}
