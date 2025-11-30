import 'package:phat_nguoi/core/presentation/widget/drawer/app_drawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';

abstract class BaseView<T extends GetxController> extends GetWidget<T> {
  const BaseView({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: onBackPress,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: AppColor.colorWhite,
          appBar: appBar(context),
          body: appBody(context),
          drawer: AppDrawer(),
        ),
      ),
    );
  }

  // child for view
  Widget appBody(BuildContext context);

  PreferredSizeWidget? appBar(BuildContext context) {
    return null;
  }

  // override on tap back button in devices
  Future<bool> onBackPress() async {
    return true;
  }
}
