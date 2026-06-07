import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';

class AddOnHold extends StatelessWidget {
  const AddOnHold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppString.onHold)),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 120.h),
              GlobalTextFormField(hint: AppString.name),
              SizedBox(height: 10.h),
              GlobalTextFormField(hint: AppString.mail),
              SizedBox(height: 10.h),
              GlobalTextFormField(
                hint: AppString.phone,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10.h),
              GlobalTextFormField(hint: AppString.nationality),
              SizedBox(height: 10.h),
              GlobalTextFormField(
                hint: AppString.nationalId,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10.h),
              SizedBox(
                width: 80.w,
                child: SwitchListTile(
                  value: false,
                  onChanged: (v) {},
                  title: Text(AppString.grads, style: AppFont.blackRegular16),
                ),
              ),

              SizedBox(height: 10.h),
              GlobalTextFormField(
                hint: AppString.birthDay,
                enabled: false,
                suffixIcon: true,
              ),
              SizedBox(height: 10.h),
              GlobalTextFormField(hint: AppString.note, maxLines: 3),
              SizedBox(height: 24.h),
              GlobalDrawerBtn(
                text: AppString.add,
                onPressed: () {},
                color: ColorManager.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
