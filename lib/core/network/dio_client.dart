import 'package:dio/dio.dart';
import '../constants/api_endpoints.dart';
import '../services/local_storage_service.dart';

class DioClient {
  late final Dio _dio;
  final LocalStorageService _storage = LocalStorageService();

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 13),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Operational Interceptors Authentication Pipeline
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final cachedData = _storage.getUserData();
          if (cachedData != null && cachedData.containsKey('token')) {
            final String? token = cachedData['token']?.toString();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          return handler.next(e);
        },
      ),
    );
  }

  Dio get instance => _dio;
}