import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phat_nguoi/core/presentation/base_view.dart';
import 'package:phat_nguoi/core/resources/asset_paths/image_paths.dart';
import 'package:phat_nguoi/features/splash/presentation/splash_controller.dart';

class SplashView extends BaseView<SplashController> {
  const SplashView({super.key});

  @override
  Widget appBody(BuildContext context) {
    return Center(
        child: Image.asset(
            ImagePaths.logo,
          width: Get.width * 0.8,
        ),
    );
  }
}
