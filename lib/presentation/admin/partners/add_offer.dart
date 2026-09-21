import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/job_offer/job_offer_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';

class AddOffer extends StatelessWidget {
  AddOffer({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<JobOfferCubit>();
    return BlocListener<JobOfferCubit, JobOfferState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      child: Scaffold(
        appBar: AppBar(title: Text("TP Offer")),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 80.h),
                GlobalTextFormField(
                  hint: AppString.name,
                  controller: cubit.name,
                ),
                SizedBox(height: 10.h),
                GlobalTextFormField(
                  hint: AppString.language,
                  controller: cubit.language,
                ),SizedBox(height: 10.h),
                GlobalTextFormField(
                  hint: AppString.salaryExample,
                  controller: cubit.salaryEx,
                ),
                SizedBox(height: 10.h),
                GlobalTextFormField(
                  controller: cubit.workAddress,
                  hint: AppString.workAddress,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10.h),
                GlobalTextFormField(
                  hint: AppString.interviewAddress,
                  controller: cubit.interviewAddress,
                ),
                SizedBox(height: 10.h),
                GlobalTextFormField(
                  controller: cubit.interviewLocation,
                  hint: AppString.interviewLocation,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10.h),
                GlobalTextFormField(
                  hint: AppString.workType,
                  controller: cubit.workType,
                ),
                SizedBox(height: 10.h),
                GlobalTextFormField(
                  hint: AppString.offerHoldDate,
                  enabled: false,
                  suffixIcon: true,
                  controller: cubit.offerHoldDate,
                ),
                SizedBox(height: 24.h),
                GlobalTextFormField(
                  hint: AppString.requiredExp,
                  controller: cubit.requiredEx,
                ),
                SizedBox(height: 10.h),
                GlobalTextFormField(
                  hint: AppString.note,
                  maxLines: 3,
                  controller: cubit.note,
                ),
                SizedBox(height: 24.h),
                GlobalDrawerBtn(
                  text: AppString.add,
                  onPressed: () {
                    context.read<JobOfferCubit>();
                  },
                  color: ColorManager.primaryColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
