import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';

abstract class ApiRepository {
  // FIXED: Removed non-existent 'protected' keyword and set clean initialization rules
  final Dio dio;

  // Constructor handles the network instance injection directly
  ApiRepository({DioClient? client}) : dio = (client ?? DioClient()).instance;

  // Framework native translation method mapping failure codes precisely
  String handleError(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return "Connection timed out with system database network nodes.";
        case DioExceptionType.receiveTimeout:
          return "Server feedback response window expired. Operational timeout.";
        case DioExceptionType.badResponse:
          final responseData = error.response?.data;
          if (responseData is Map && responseData.containsKey('message')) {
            return responseData['message'].toString();
          }
          return "Server engine rejected data serialization format rules.";
        case DioExceptionType.connectionError:
          return "Active internet connectivity framework missing or unstable.";
        default:
          return "Internal network communication layout error detected.";
      }
    }
    return error.toString();
  }
}