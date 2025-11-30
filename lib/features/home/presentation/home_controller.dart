import 'package:phat_nguoi/core/resources/constant/vehicle_enum.dart';
import 'package:get/get.dart';
import 'package:phat_nguoi/core/mixin/app_validator_password_mixin.dart';
import 'package:phat_nguoi/core/mixin/app_validator_phone_number_mixin.dart';
import 'package:phat_nguoi/core/presentation/base_controller.dart';

class HomeController extends BaseController
    with AppValidatorPhoneNumberMixin, AppValidatorPasswordMixin {
  final isShowPassword = RxBool(false);

  final selected = VehicleEnum.car.obs;

  void onChangeHidePassword() {
    isShowPassword.value = !isShowPassword.value;
  }

  void onChangePhoneNumber(String? value) {
    formKeyPhoneNumber.currentState!.validate();
  }

  void onChangePassword(String? value) {
    formKeyPassword.currentState!.validate();
  }

  void onLogin() {
    print('logined');
  }

  void onGoToForgotPassword() {}
  void onGoToTerm() {}
  void onGoToPolicy() {}
  void onGoToRegister() {}
}
