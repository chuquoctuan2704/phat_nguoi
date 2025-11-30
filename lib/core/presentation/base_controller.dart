import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:phat_nguoi/core/mixin/app_loader_mixin.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';
import 'package:phat_nguoi/main/data/data_source/handle_network_error/exceptions.dart';

class BaseController extends GetxController with AppLoaderMixin {
  final errorMessagePresent = RxnString();
  final isError = false.obs;
  Function(String)? onError;

  void consumeState<T>(
    Future<T> function, {
    Function(T)? onSuccess,
    Function(String)? onError,
  }) {
    this.onError = onError;
    Get.showOverlay<T>(
      asyncFunction: () => function,
      loadingWidget: loadingWidget,
      opacityColor: AppColor.transparent,
    ).then((value) {
      errorMessagePresent.value = null;
      isError.value = false;
      onSuccess?.call(value);
    }).onError((DioError error, stackTrace) {
      isError.value = true;
      NetworkException.handleError(error);
    });
  }
}
