import 'package:get/get.dart';
import 'package:phat_nguoi/core/presentation/base_bindings.dart';
import 'package:phat_nguoi/features/splash/presentation/splash_controller.dart';

class SplashBinding extends BaseBindings {
  @override
  void bindingsController() {
    Get.lazyPut(SplashController.new);
  }

  @override
  void bindingsRepository() {}

  @override
  void bindingsUseCase() {}
}
