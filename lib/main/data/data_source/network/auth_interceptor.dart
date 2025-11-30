import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' as getx;

class AuthInterceptors extends InterceptorsWrapper {
  String? accessToken;
  String? deviceId;

  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    // NetworkException.handleError(err);
    super.onError(err, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // if (response.data is Map &&
    //     response.data['data'] is Map &&
    //     response.data['data']['accessToken'] != null) {
    //   accessToken = response.data['data']['accessToken'];
    // }
    super.onResponse(response, handler);
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await _setHeader(options);
    super.onRequest(options, handler);
  }

  Future<void> _setHeader(RequestOptions options) async {
    /// Add access token to header before request
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    final deviceInfo = DeviceInfoPlugin();
    if (Platform.isIOS) {
      final iosDeviceInfo = await deviceInfo.iosInfo;
      options.headers['DeviceId'] = deviceId;
      options.headers['PlatformVersion'] = iosDeviceInfo.systemVersion;
      options.headers['PlatformName'] = 'IOS';
    } else if (Platform.isAndroid) {
      final androidDeviceInfo = await deviceInfo.androidInfo;
      options.headers['DeviceId'] = deviceId;
      options.headers['PlatformVersion'] = androidDeviceInfo.version.release;
      options.headers['PlatformName'] = 'ANDROID';
    }
  }
}
