import 'dart:math';

import 'package:flutter/material.dart';

extension AppColor on Color {
  static const transparent = Colors.transparent;
  static const colorWhite = Color(0xFFFFFFFF);
  static const colorBlack = Color(0xFF000000);
  static const color0E1214 = Color(0xFF0E1214);
  static const background = Color(0xFF2f759e);
  static const colorEEEEEE = Color(0xFFEEEEEE);
  static const colorDC3131 = Color(0xFFDC3131);
  static const color5B91F4 = Color(0xFF5B91F4);
  static const colorAFAFAF = Color(0xFFAFAFAF);
  static const colorF6F6F6 = Color(0xFFF6F6F6);
  static const colorDD1327 = Color(0xFFDD1327);
  static const colorFE302D = Color(0xFFFE302D);
  static const color32383E = Color(0xFF32383E);
  static const color383737 = Color(0xFF383737);
  static const color1890FF = Color(0xFF1890FF);
  static const colorBorder = Color(0xFF0dcaf0);
  static const colorBackgroundChecked = Color(0xFF198754);
  static const colorBorderChecked = Color(0xFF146c43);

  static const MaterialColor secondaryBlue = MaterialColor(
    0xFF276EF1,
    <int, Color>{
      50: Color(0xFFEEF3FE),
      100: Color(0xFFD4E2FC),
      200: Color(0xFFA0BFF9),
      300: Color(0xFF5B91F4),
      400: Color(0xFF276EF1),
      500: Color(0xFF1E54B7),
      600: Color(0xFF174291),
      700: Color(0xFF102C60),
    },
  );
  static const MaterialColor secondaryRed = MaterialColor(
    0xFFD44333,
    <int, Color>{
      50: Color(0xFFFDF0EF),
      100: Color(0xFFFADBD7),
      200: Color(0xFFF4AFA7),
      300: Color(0xFFEB7567),
      400: Color(0xFFD44333),
      500: Color(0xFFAE372A),
      600: Color(0xFF892C21),
      700: Color(0xFF5C1D16),
    },
  );
  static const MaterialColor secondaryOrange = MaterialColor(
    0xFFED6E33,
    <int, Color>{
      50: Color(0xFFFEF3EF),
      100: Color(0xFFFBE2D6),
      200: Color(0xFFF7BFA5),
      300: Color(0xFFF19164),
      400: Color(0xFFED6E33),
      500: Color(0xFFB45427),
      600: Color(0xFF8E421F),
      700: Color(0xFF5F2C14),
    },
  );
  static const MaterialColor secondaryYellow = MaterialColor(
    0xFFFFC043,
    <int, Color>{
      50: Color(0xFFFFFAF0),
      100: Color(0xFFFFF2D9),
      200: Color(0xFFFFE3AC),
      300: Color(0xFFFFCF70),
      400: Color(0xFFFFC043),
      500: Color(0xFFBC8B2C),
      600: Color(0xFF997328),
      700: Color(0xFF664D1B),
    },
  );

  static const MaterialColor secondaryGreen = MaterialColor(
    0xFF3AA76D,
    <int, Color>{
      50: Color(0xFFF0F9F4),
      100: Color(0xFFDAF0E3),
      200: Color(0xFFAEDDC2),
      300: Color(0xFF73C496),
      400: Color(0xFF3AA76D),
      500: Color(0xFF368759),
      600: Color(0xFF2B6B46),
      700: Color(0xFF1C472F),
    },
  );

  static const MaterialColor secondaryPurple = MaterialColor(
    0xFF7356BF,
    <int, Color>{
      50: Color(0xFFF4F1FA),
      100: Color(0xFFE3DDF2),
      200: Color(0xFFC1B5E3),
      300: Color(0xFF957FCE),
      400: Color(0xFF7356BF),
      500: Color(0xFF574191),
      600: Color(0xFF453473),
      700: Color(0xFF2E224C),
    },
  );

  static const MaterialColor secondaryBrown = MaterialColor(
    0xFF3AA76D,
    <int, Color>{
      50: Color(0xFFF7F3F1),
      100: Color(0xFFEBE0DB),
      200: Color(0xFFD2BBB0),
      300: Color(0xFFB18977),
      400: Color(0xFF99644C),
      500: Color(0xFF744C3A),
      600: Color(0xFF5C3C2E),
      700: Color(0xFF3D281E),
    },
  );

  static const splashGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFBF000C),
      Color(0xFF10375E),
    ],
  );

  static const registerButtonGradient = LinearGradient(
    colors: [
      Color(0xFF151515),
      Color(0xFFDD1829),
      Color(0xFFDD1327),
    ],
    stops: [
      0.3954,
      0.3955,
      1,
    ],
    transform: GradientRotation(pi * 4.4),
  );
}
