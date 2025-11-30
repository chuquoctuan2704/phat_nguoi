
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:phat_nguoi/core/resources/constant/regex_constants.dart';

mixin AppValidatorPasswordMixin {

  final formKeyPassword = GlobalKey<FormState>();
  final isValidatedPassword = RxBool(false);

  String? validatorPassword(String? input) {
    if (input == null || input.isEmpty) {
      isValidatedPassword.value = false;
      return null;
    }
    if (!RegexConstants.passwordRegex.hasMatch(input)) {
      isValidatedPassword.value = false;
      return "Mật khẩu chỉ bao gồm chữ thường hoặc chữ in hoa hoặc số";
    }
    if (input.length < 8) {
      isValidatedPassword.value = false;
      return "Mật khẩu phải có độ dài ít nhất 8 ký tự";
    }
    isValidatedPassword.value = true;
    return null;
  }
}