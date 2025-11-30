import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:phat_nguoi/main/data/data_source/network/auth_interceptor.dart';
import 'package:phat_nguoi/main/domain/configs/app_flavor.dart';

class NetworkBinding extends Bindings {
  final baseUrl = FlavorConfig.instance.values.baseUrl;

  @override
  void dependencies() {
    Get.put(Dio());
    Get.put(AuthInterceptors());
    _bindingDio();
    _bindingApiClient();
  }

  void _bindingDio() {
    final dio = Get.find<Dio>();
    dio.options = BaseOptions(
      receiveTimeout: const Duration(seconds: 30),
      connectTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
    );
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          responseBody: true,
          error: true,
          requestHeader: true,
          responseHeader: false,
          request: false,
          requestBody: true,
        ),
      );
      dio.interceptors.add(Get.find<AuthInterceptors>());
    }
  }

  void _bindingApiClient() {
    // final dio = Get.find<Dio>();
    // Get.put(
    //   NetworkDataSource(
    //     dio,
    //     baseUrl: baseUrl,
    //   ),
    // );
  }
}
