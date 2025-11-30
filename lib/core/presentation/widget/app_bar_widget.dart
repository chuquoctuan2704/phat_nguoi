import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';
import 'package:phat_nguoi/core/resources/app_text_style.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    Key? key,
    required this.title,
    this.backgroundColor,
    this.height = kToolbarHeight,
    this.onTapIconBack,
    this.isUseAppBar = true,
    this.leading,
    this.imageIconLeading,
    this.actionIcon,
    this.titleWidget,
  }) : super(key: key);

  final String title;
  final Color? backgroundColor;
  final double height;
  final VoidCallback? onTapIconBack;
  final bool isUseAppBar;
  final Widget? leading;
  final List<Widget>? actionIcon;
  final String? imageIconLeading;
  final Widget? titleWidget;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? AppColor.colorDC3131,
      // ),
      title: titleWidget ??
          Text(
            title,
            style:
                AppTextStyle.textStyle18.copyWith(color: AppColor.colorWhite),
          ),
      centerTitle: true,
      elevation: 0,
      // leading: leading ??
      //     IconButton(
      //       onPressed: onTapIconBack ?? Get.back,
      //       icon: const Icon(Icons.arrow_back),
      //     ),
      actions: (actionIcon != null && actionIcon!.isNotEmpty)
          ? actionIcon
          : [const SizedBox()],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
