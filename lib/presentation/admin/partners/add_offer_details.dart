import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';

class AddOfferDetails extends StatelessWidget {
  TextEditingController name = TextEditingController();
  TextEditingController language = TextEditingController();
  TextEditingController salaryEx = TextEditingController();
  TextEditingController workAddress = TextEditingController();
  TextEditingController interviewAddress = TextEditingController();
  TextEditingController interviewLocation = TextEditingController();
  TextEditingController workType = TextEditingController();
  TextEditingController offerHoldDate = TextEditingController();
  TextEditingController requiredEx = TextEditingController();
  TextEditingController note = TextEditingController();
  void Function()? onTap;

  AddOfferDetails({
    required this.name,
    required this.language,
    required this.interviewLocation,
    required this.interviewAddress,
    required this.offerHoldDate,
    required this.requiredEx,
    required this.workType,
    required this.workAddress,
    required this.salaryEx,
    required this.note,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 80.h),
            GlobalTextFormField(hint: AppString.name, controller: name),
            SizedBox(height: 10.h),
            GlobalTextFormField(hint: AppString.language, controller: language),
            SizedBox(height: 10.h),
            GlobalTextFormField(
              hint: AppString.salaryExample,
              controller: salaryEx,
            ),
            SizedBox(height: 10.h),
            GlobalTextFormField(
              controller: workAddress,
              hint: AppString.workAddress,
            ),
            SizedBox(height: 10.h),
            GlobalTextFormField(
              hint: AppString.interviewAddress,
              controller: interviewAddress,
            ),
            SizedBox(height: 10.h),
            GlobalTextFormField(
              controller: interviewLocation,
              hint: AppString.interviewLocation,
            ),
            SizedBox(height: 10.h),
            GlobalTextFormField(hint: AppString.workType, controller: workType),
            SizedBox(height: 10.h),
            GlobalTextFormField(
              hint: AppString.offerHoldDate,
              enabled: true,
              suffixIcon: true,
              controller: offerHoldDate,
              onTap: onTap,
            ),
            SizedBox(height: 24.h),
            GlobalTextFormField(
              hint: AppString.requiredExp,
              controller: requiredEx,
              notRequired: true,
            ),
            SizedBox(height: 10.h),
            GlobalTextFormField(
              hint: AppString.note,
              maxLines: 3,
              controller: note,
              notRequired: true,
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
