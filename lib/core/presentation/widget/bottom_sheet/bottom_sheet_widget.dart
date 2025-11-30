import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';
import 'package:phat_nguoi/core/resources/app_edge_insets.dart';
import 'package:phat_nguoi/core/resources/app_text_style.dart';

class BottomSheetWidget {
  static void showBottomSheet({
    required Widget content,
    required String title,
    Widget? trailing,
    Widget? leading,
    MainAxisSize mainAxisSize = MainAxisSize.min,
    EdgeInsetsGeometry padding = AppEdgeInsets.horizontal24,
  }) {
    Get.bottomSheet(
      isScrollControlled: true,
      Container(
        decoration: const BoxDecoration(
          color: AppColor.colorWhite,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        padding: AppEdgeInsets.top15,
        child: Column(
          mainAxisSize: mainAxisSize,
          children: [
            Padding(
              padding: AppEdgeInsets.horizontal24,
              child: Stack(
                children: [
                  Center(
                    child: Padding(
                      padding: AppEdgeInsets.vertical12,
                      child: Text(
                        title,
                        style: AppTextStyle.textStyle18.copyWith(
                          color: AppColor.color0E1214,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 12,
                    child: trailing ??
                        InkWell(
                          onTap: Get.back,
                          child: const Icon(Icons.close),
                        ),
                  ),
                  Positioned(
                    left: 0,
                    top: 12,
                    child: leading ?? const SizedBox(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            const Divider(
              color: AppColor.colorEEEEEE,
              height: 1,
              thickness: 2,
            ),
            Padding(
              padding: padding,
              child: SafeArea(bottom: true, child: content),
            ),
          ],
        ),
      ),
    );
  }
}
