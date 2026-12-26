import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/job_offer/job_offer_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/presentation/admin/partners/widget/description_offer_item.dart';
import 'package:superheros/presentation/admin/partners/widget/material_offer_item.dart';

class OfferDetails extends StatelessWidget {
  const OfferDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<JobOfferCubit>().selectedOffer;
    return Scaffold(
        appBar: AppBar(title: Text(cubit!.name)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 22.h),
              Text(
                cubit!.holdDate.toText,
                style: AppFont.blackBold18,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Text(
                cubit.language,
                style: AppFont.blackBold22,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              DescriptionOfferItem(
                salary:cubit.salaryEx!,
                location: cubit.inerLocation,
                typeOfWork: cubit.workType,
                description: cubit.description,
              ),
              SizedBox(height: 16.h),
              MaterialOfferItem(materials: cubit.materials),
              SizedBox(height: 42.h),
              Text("Note", style: AppFont.blackRegular16),
              Text(
                cubit.note,
                style: AppFont.blackRegular16,
              ),
            ],
          ),
        ),
        drawer: Drawer(
          child: Column(
            children: [
              SizedBox(height: 62.h),
              Text(AppString.status, style: AppFont.grey22),
              SizedBox(height: 20.h),
              GlobalDrawerBtn(
                text: AppString.active,
                onPressed: () {
                  Navigator.pop(context);
                  showDatePicker(
                    context: context,
                    firstDate: DateTime.now().add(Duration(days: -7)),
                    lastDate: DateTime.now().add(Duration(days: 730)),
                  );
                },
                color: ColorManager.activeGreenColor,
              ),
              GlobalDrawerBtn(
                text: AppString.onHold,
                onPressed: () {},
                color: ColorManager.redColor,
              ),
              SizedBox(height: 62.h),
              Text(AppString.setting, style: AppFont.grey22),
              SizedBox(height: 20.h),
              GlobalDrawerBtn(text: AppString.update, onPressed: () {}),
              GlobalDrawerBtn(
                text: AppString.delete,
                onPressed: () {},
                color: ColorManager.redColor,
              ),
            ],
          ),
        ),

    );
  }
}
extension on DateTime {
  String get toText{
    return "$day - $month - $year";
  }
}