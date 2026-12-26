import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/assets_manager.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/presentation/admin/partners/widget/description_offer_item.dart';
import 'package:superheros/presentation/admin/partners/widget/material_offer_item.dart';

class ScheduleOfferDetails extends StatelessWidget {
  const ScheduleOfferDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TP")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 22.h),
              Text(
                "13-02-2001",
                style: AppFont.blackBold18,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.h),
              Text(
                "English",
                style: AppFont.blackBold22,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              DescriptionOfferItem(
                salary: "Up to 19K",
                location: "5th settlement",
                typeOfWork: "Rotational",
                description: "asdas",
              ),
              SizedBox(height: 16.h),
              MaterialOfferItem(materials: "less than 24h to mention it"),
              SizedBox(height: 42.h),
              Text("Note", style: AppFont.blackRegular16),
              Text(
                "any important data or note for offer",
                style: AppFont.blackRegular16,
              ),
              SizedBox(height: 16.h),
              SwitchListTile(
                value: false,
                onChanged: (v) {},
                title: Text(
                  "Experience with CS",
                  style: AppFont.blackRegular16,
                ),
              ),
              Row(
                children: [
                  Text("Ask him About EXP", style: AppFont.grey16),
                  SizedBox(height: 16.h),
                  IconButton(
                    onPressed: () {},
                    icon: SizedBox(
                      width: 24.w,
                      height: 24.h,
                      child: Image.asset(AssetsManager.whatsappIcon),
                    ),
                  ),
                ],
              ),
              GlobalDrawerBtn(
                text: AppString.schedule,
                style: AppFont.white16,
                color: ColorManager.primaryColor,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
