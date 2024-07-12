import 'package:flutter/material.dart';

class GlobalStyles {
  static const primaryColorOne = Color(0xFFDF2C62);
  static const lightPrimaryColor = Color(0xFFFFF0F0);
  static const primaryColorTwo = Color(0xE77817FF);
  static const lightGreyColor = Color(0xFFABABAB);
  static const primaryLightGreyColor = Color(0xFFECEAF1);
  static const primaryLinearGradientColor = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFE77817),
        Color(0xFFDD137B),
      ]);
  static const defaultBreadCrumbgradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFF8F8F8),
        Color(0xFFF8F8F8),
      ]);
  static TextStyle h1 = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
  );
  static TextStyle h25 = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
  );
  static TextStyle h3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );
  static TextStyle h4 = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );

  static TextStyle pSize20 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.normal,
  );
  static TextStyle pSize18 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.normal,
  );
  static TextStyle pSize16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
  static TextStyle pSize14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );
  static TextStyle pSize12 = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
  );
  static TextStyle pSize10 = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.normal,
  );
}
