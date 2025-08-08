import 'package:dio/dio.dart';

class ApiClient {
  ApiClient._();
  static final instance = Dio(BaseOptions(
    baseUrl: 'http://10.0.2.2:8000', // TODO: set your FastAPI URL (Android emulator localhost)
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 20),
  ));
}
