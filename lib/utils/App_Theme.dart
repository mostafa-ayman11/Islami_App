import 'package:flutter/material.dart';
import 'package:untitled9/utils/App_Colors.dart';

class AppTheme {
  static final ThemeData DarkTheme = ThemeData(
    scaffoldBackgroundColor: AppColor.transparentColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColor.whiteColor,
      unselectedItemColor: AppColor.blackColor,
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColor.whiteColor,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColor.blackColor,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColor.praimaryColor),
    ),
  );
}
