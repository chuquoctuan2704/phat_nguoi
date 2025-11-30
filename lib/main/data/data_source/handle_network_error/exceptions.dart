import 'package:dio/dio.dart';
import 'package:phat_nguoi/main/data/data_source/model/api_response.dart';

class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  NetworkException(this.message, {this.statusCode});

  static NetworkException handleError(DioError error) {
    switch (error.type) {
      case DioErrorType.cancel:
        return NetworkException("Request timed out",
            statusCode: error.response?.statusCode);
      case DioErrorType.connectionTimeout:
        return NetworkException("Request timed out",
            statusCode: error.response?.statusCode);
      case DioErrorType.receiveTimeout:
        return NetworkException("Request timed out",
            statusCode: error.response?.statusCode);
      case DioErrorType.sendTimeout:
        return NetworkException("Request timed out",
            statusCode: error.response?.statusCode);
      case DioErrorType.unknown:
        if (error.response?.data is Map<String, dynamic>) {
          var errorResponse =
              ApiResponse.fromJson(error.response?.data, (json) => Object());
          return NetworkException(errorResponse.messages ?? "",
              statusCode: error.response?.statusCode);
        } else {
          return NetworkException("An unexpected problem has occurred",
              statusCode: error.response?.statusCode);
        }
      // case DioErrorType.other:
      //   if (error.error is SocketException) {
      //     return ServerException("Can't connect to the internet",
      //         statusCode: error.response?.statusCode);
      //   } else {
      //     return ServerException("An unexpected problem has occurred",
      //         statusCode: error.response?.statusCode);
      //   }
      default:
        return NetworkException("An unexpected problem has occurred",
            statusCode: error.response?.statusCode);
    }
  }
}
