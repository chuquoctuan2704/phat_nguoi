import 'package:phat_nguoi/features/home/presentation/home_controller.dart';
import 'package:get/get.dart';
import 'package:phat_nguoi/core/presentation/base_bindings.dart';

class HomeBinding extends BaseBindings {
  @override
  void bindingsController() {
    Get.lazyPut(() => HomeController());
  }

  @override
  void bindingsRepository() {}

  @override
  void bindingsUseCase() {}
}
