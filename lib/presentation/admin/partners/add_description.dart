import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/job_offer/job_offer_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';
import 'package:superheros/route_manager.dart';

class AddDescription extends StatelessWidget {
  AddDescription({super.key});

  final descriptionForm = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<JobOfferCubit, JobOfferState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      child: Scaffold(
        appBar: AppBar(title: Text("TP Offer")),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Form(
            key: descriptionForm,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 46.h),
                Expanded(
                  child: Scrollbar(
                    child: TextFormField(
                      maxLines: null,
                      controller: context.read<JobOfferCubit>().description,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: AppString.description,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30.h),
                GlobalDrawerBtn(
                  text: AppString.next,
                  color: ColorManager.primaryColor,
                  onPressed: () {
                    if (descriptionForm.currentState!.validate()) {
                      Navigator.pushNamed(context, RouteManager.addMaterial);
                    }
                  },
                ),
                SizedBox(height: 30.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
