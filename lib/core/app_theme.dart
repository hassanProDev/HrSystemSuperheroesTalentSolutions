import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/color_manager.dart';

import 'app_font.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,

    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(color: Colors.white),
      centerTitle: true,
      titleTextStyle: AppFont.whiteBold24,
      foregroundColor: ColorManager.primaryColor,
      backgroundColor: ColorManager.primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
      ),
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: Colors.white,
      width: 220.w,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(topRight: Radius.circular(45.r)),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(500)),
      backgroundColor: ColorManager.primaryColor,
      iconSize: 35.sp,
    ),
  );
}
