import 'package:phat_nguoi/core/resources/app_border_radius.dart';
import 'package:flutter/material.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';
import 'package:phat_nguoi/core/resources/app_text_style.dart';

class AppButtonPrimary extends StatelessWidget {
  const AppButtonPrimary({
    Key? key,
    required this.onTap,
    this.isEnable = true,
    required this.title,
    this.minHeight = 55,
    this.buttonColor,
    this.buttonGradientColor,
    this.titleColor = Colors.white,
    this.borderRadius,
    this.messageNotEnable,
  }) : super(key: key);
  final VoidCallback onTap;
  final bool isEnable;
  final String title;
  final double minHeight;
  final Color? buttonColor;
  final Gradient? buttonGradientColor;
  final Color titleColor;
  final BorderRadius? borderRadius;
  final String? messageNotEnable;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColor.transparent,
      child: InkWell(
        onTap: isEnable ? onTap : null,
        borderRadius: borderRadius ?? AppBorderRadius.circular4,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: borderRadius ?? AppBorderRadius.circular4,
            gradient: _buildColor(isEnable),
          ),
          child: Container(
            constraints: BoxConstraints(
              minWidth: 88.0,
              minHeight: minHeight,
            ),
            // min sizes for Material buttons
            alignment: Alignment.center,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyle.textStyle16.copyWith(
                fontWeight: FontWeight.w600,
                color: isEnable ? titleColor : AppColor.colorF6F6F6,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Gradient? _buildColor(bool isEnable) {
    switch (isEnable) {
      case true:
        if (buttonGradientColor != null) {
          return buttonGradientColor;
        }
        if (buttonColor != null) {
          return LinearGradient(
            colors: [
              buttonColor!,
              buttonColor!,
            ],
          );
        }
        return const LinearGradient(
          colors: [
            AppColor.colorFE302D,
            AppColor.colorFE302D,
          ],
        );
      case false:
        return const LinearGradient(
          colors: [
            AppColor.colorFE302D,
            AppColor.colorFE302D,
          ],
        );
    }
    return null;
  }
}
