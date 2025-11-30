import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';
import 'package:phat_nguoi/main/domain/configs/app_flavor.dart';
import 'package:phat_nguoi/main/presentation/binding/main_binding.dart';

Future<void> configMain(Flavor flavor) async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  setPreferredOrientations();
  await FlavorConfig.setup(flavor);
  await MainBinding().dependencies();

  // Timer.periodic(const Duration(seconds: 1), (timer) {
  //   _logout();
  // });
}

// void _logout() {
//   print("logout ===========");
// }

void setPreferredOrientations() {
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [
    SystemUiOverlay.bottom,
    SystemUiOverlay.top,
  ]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    systemNavigationBarColor: Colors.transparent,
    systemNavigationBarIconBrightness: Brightness.light,
    statusBarColor: AppColor.colorWhite,
    statusBarIconBrightness: Brightness.dark,
  ));
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
}
