import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';

class GlobalSearch extends StatelessWidget {
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  const GlobalSearch({super.key,this.onChanged,this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      controller: controller,
      decoration: InputDecoration(
        fillColor: ColorManager.lightPinkColor,
        hintText: AppString.search,
        isDense: true,
        filled: true,
        suffixIcon: Icon(Icons.search),
        focusedBorder:OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: ColorManager.textGrayColor,width: 0.1.sp),
        ) ,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: ColorManager.textGrayColor,width: 0.1.sp),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: ColorManager.textGrayColor,width: 0.1.sp),
        ),
      ),
    );
  }
}
