import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/job_offer/job_offer_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/route_manager.dart';

class AddDescription extends StatelessWidget {
TextEditingController description;
  AddDescription({super.key,required this.description});


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 46.h),
          Expanded(
            child: Scrollbar(
              child: TextFormField(
                maxLines: null,
                controller: description,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: AppString.description,
                ),
              ),
            ),
          ),
          SizedBox(height: 30.h),
],
      ),
    );
  }
}
