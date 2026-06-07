import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';

class AddRecruiter extends StatelessWidget {
  const AddRecruiter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.newRecruiter)),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 202.h),
              GlobalTextFormField(hint: AppString.name),
              SizedBox(height: 10.h),
              GlobalTextFormField(hint: AppString.mail),
              SizedBox(height: 10.h),
              GlobalTextFormField(hint: AppString.phone),
              SizedBox(height: 10.h),
              GlobalTextFormField(hint: AppString.major),
              SizedBox(height: 30.h),
              GlobalDrawerBtn(
                color: ColorManager.primaryColor,
                text: AppString.add,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
