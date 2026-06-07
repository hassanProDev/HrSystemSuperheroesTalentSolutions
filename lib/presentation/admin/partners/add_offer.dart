import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';

class AddOffer extends StatelessWidget {
  const AddOffer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TP Offer")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 80.h),
              GlobalTextFormField(hint: AppString.name),
              SizedBox(height: 10.h),
              GlobalTextFormField(hint: AppString.salaryExample),
              SizedBox(height: 10.h),
              GlobalTextFormField(
                hint: AppString.workAddress,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10.h),
              GlobalTextFormField(hint: AppString.interviewAddress),
              SizedBox(height: 10.h),
              GlobalTextFormField(
                hint: AppString.interviewLocation,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 10.h),
              GlobalTextFormField(hint: AppString.workType,),
              SizedBox(height: 10.h),
              GlobalTextFormField(
                hint: AppString.offerHoldDate,
                enabled: false,
                suffixIcon: true,
              ),
              SizedBox(height: 24.h), GlobalTextFormField(
                hint: AppString.requiredExp,
              ),SizedBox(height: 10.h),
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
