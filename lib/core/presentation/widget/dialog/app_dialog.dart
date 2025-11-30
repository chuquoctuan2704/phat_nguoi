import 'package:flutter/material.dart';
import 'package:phat_nguoi/core/presentation/widget/dialog/contents/alert_dialog_content.dart';
import 'package:phat_nguoi/core/presentation/widget/dialog/contents/two_button_dialog_content.dart';
import 'package:phat_nguoi/main/domain/routes/route_navigation.dart';

import 'contents/one_button_dialog_content.dart';

class AppDialog {
  static Future showTwoButtonDialog({
    required Widget child,
    required String titleLeft,
    required String titleRight,
    required VoidCallback onClickLeft,
    required VoidCallback onClickRight,
  }) =>
      showDialog(
        context: currentContext!,
        barrierDismissible: false,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: TwoButtonDialogContent(
              titleLeft: titleLeft,
              titleRight: titleRight,
              onClickLeft: onClickLeft,
              onClickRight: onClickRight,
              child: child,
            ),
          );
        },
      );

  static Future showAlertDialog({
    required Widget child,
    required String titleRight,
    required VoidCallback onClickRight,
  }) =>
      showDialog(
        context: currentContext!,
        barrierDismissible: false,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: AlertDialogContent(
              titleRight: titleRight,
              onClickRight: onClickRight,
              child: child,
            ),
          );
        },
      );

  static Future showOneButtonDialog({
    required Widget child,
    required String title,
    required VoidCallback onClick,
    bool isDefault = true,
    Color? colorButton,
    bool barrierDismissible = false,
  }) =>
      showDialog(
        context: currentContext!,
        barrierDismissible: barrierDismissible,
        builder: (context) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            child: OneButtonDialogContent(
              title: title,
              onClick: onClick,
              colorButton: colorButton,
              isDefault: isDefault,
              child: child,
            ),
          );
        },
      );
}
