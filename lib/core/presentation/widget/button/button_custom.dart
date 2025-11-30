import 'package:phat_nguoi/core/resources/app_border_radius.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';

class ButtonCustom extends StatelessWidget {
  const ButtonCustom({
    Key? key,
    required this.child,
    required this.onPress,
    this.borderRadius,
  }) : super(key: key);

  final Widget child;
  final Callback onPress;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.transparent,
      child: InkWell(
        borderRadius: borderRadius ?? AppBorderRadius.circular4,
        onTap: onPress,
        child: child,
      ),
    );
  }
}
