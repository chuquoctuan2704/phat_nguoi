import 'package:flutter/material.dart';
import 'package:phat_nguoi/main/domain/configs/app_configs.dart';
import 'package:phat_nguoi/main/domain/configs/app_flavor.dart';
import 'package:phat_nguoi/main/presentation/main_app.dart';

void main() async {
  configMain(Flavor.prod).then((value) => runApp(run()));
}
