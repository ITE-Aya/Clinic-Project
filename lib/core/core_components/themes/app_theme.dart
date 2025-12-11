import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../consts/color_const.dart';

class AppTheme {
  static AppTheme? _instance;

  AppTheme._();

  factory AppTheme() => _instance ??= AppTheme._();

  ThemeData get lightTheme => ThemeData(
        checkboxTheme: CheckboxThemeData(
            side: BorderSide(color: AppColors.blue, width: .5.vmin),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(1.vmin))),
        primaryColor: AppColors.blue,
        elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
          elevation: 5,
        )),
        scaffoldBackgroundColor: AppColors.white,
        colorScheme: ColorScheme.light(
          primary: AppColors.blue,
          secondary: AppColors.blue,
        ),
        listTileTheme: ListTileThemeData(
            titleTextStyle: TextStyle(fontSize: 14.spa, color: AppColors.black),
            subtitleTextStyle: TextStyle(
                fontSize: 13.spa, color: AppColors.black.withOpacity(0.8)),
            iconColor: AppColors.black.withOpacity(0.8)),
        iconTheme: IconThemeData(
            color: AppColors.black.withOpacity(0.8), size: 7.5.vmin),
        appBarTheme: AppBarTheme(
          centerTitle: true,
          shape: RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(2.5.vmin))),
          shadowColor: AppColors.grey,
          backgroundColor: AppColors.blue,
          foregroundColor: AppColors.white,
          elevation: 1,
        ),
      );
}
