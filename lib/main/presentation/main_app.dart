import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Trans;
import 'package:phat_nguoi/core/resources/asset_paths/assets_paths.dart';
import 'package:phat_nguoi/main/domain/localizations/localization_service.dart';
import 'package:phat_nguoi/main/domain/routes/app/app_pages.dart';
import 'package:phat_nguoi/main/domain/routes/app/app_routes.dart';

Widget run() {
  return EasyLocalization(
    supportedLocales: LocalizationService.supportedLocales,
    path: AssetsPaths.translations,
    fallbackLocale: LocalizationService.defaultLocale,
    child: MainApp(),
  );
}

class MainApp extends StatelessWidget {
  MainApp({Key? key}) : super(key: key);

  final Key uniKey = UniqueKey();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: GetMaterialApp(
        key: uniKey,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: LocalizationService.supportedLocales,
        locale: LocalizationService.locale,
        localeResolutionCallback:
            (Locale? deviceLocale, Iterable<Locale> supportedLocales) {
          for (final Locale locale in supportedLocales) {
            if (locale.languageCode == deviceLocale?.languageCode) {
              return deviceLocale;
            }
          }
          return supportedLocales.first;
        },
        onGenerateTitle: (BuildContext context) => "app_name".tr(),
        initialRoute: AppRoutes.splash,
        getPages: AppPages.features,
      ),
    );
  }
}
