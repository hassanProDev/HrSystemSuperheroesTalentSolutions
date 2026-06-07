import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/color_manager.dart';

class AppFont {
  static TextStyle whiteBold24 = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 24.sp,
    color: Colors.white,
  );
  static TextStyle white16 = TextStyle(fontSize: 16.sp, color: Colors.white);
  static TextStyle cyan16 = white16.copyWith(color: ColorManager.cyanColor);
  static TextStyle grey22 = TextStyle(
    fontSize: 22.sp,
    color: ColorManager.titleGrayColor,
  );
  static TextStyle blackBold24 = whiteBold24.copyWith(color: Colors.black);
  static TextStyle blackBold22 = whiteBold24.copyWith(color: Colors.black,fontSize: 22.sp);
  static TextStyle blackBold18 = blackBold24.copyWith(fontSize: 18.sp);
  static TextStyle blackMedium16 = TextStyle(
    fontSize: 16.sp,
    color: ColorManager.titleGrayColor,
    fontWeight: FontWeight.w500,
  );
  static TextStyle blackRegular16 = blackMedium16.copyWith(
    fontWeight: FontWeight.normal,
  );
  static TextStyle grey14 = grey22.copyWith(
    color: ColorManager.textGrayColor,
    fontSize: 14.sp,
  );
  static TextStyle grey16 = grey14.copyWith(fontSize: 16.sp);
}
