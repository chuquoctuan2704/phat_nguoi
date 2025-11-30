
import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:phat_nguoi/core/resources/constant/regex_constants.dart';

mixin AppValidatorPhoneNumberMixin {

  final formKeyPhoneNumber = GlobalKey<FormState>();
  final isValidatedPhoneNumber = RxBool(false);

  String? validatorPhoneNumber(String? input) {
    if (input == null || input.isEmpty) {
      isValidatedPhoneNumber.value = false;
      return null;
    }
    if (!RegexConstants.phoneNumberRegex.hasMatch(input)) {
      isValidatedPhoneNumber.value = false;
      return "Định dạng số điện thoại không chính xác";
    }
    isValidatedPhoneNumber.value = true;
    return null;
  }
}