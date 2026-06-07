import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/assets_manager.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/data/entity/candidate.dart';

class CandidateData extends StatelessWidget {
  // final String name;
  // final String phone;
  // final String id;
  // final String mail;
  // final String nationality;
  // final String major;
  // final String birthday;
  // final String age;
  // final String? grad;
  // final bool militaryState;
  final Candidate candidate;

  const CandidateData({super.key, required this.candidate});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: ColorManager.lightPinkColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 15.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(candidate.name, style: AppFont.blackRegular16),
                Text(candidate.nationalId, style: AppFont.grey14),
                Text(candidate.phone, style: AppFont.grey14),
                Text(candidate.mail, style: AppFont.grey14),
                Text(candidate.nationality, style: AppFont.grey14),
                Text(
                  "Military :${candidate.military ? "Completed" : "NA"}",
                  style: AppFont.grey14,
                ),
                Text(candidate.gradState, style: AppFont.grey14),
                Text(candidate.faculty, style: AppFont.grey14),

                Row(
                  children: [
                    Text(candidate.birth.toString(), style: AppFont.grey14),
                    Text("Age : ${candidate.age}", style: AppFont.grey14),
                  ],
                ),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: SizedBox(
                    width: 24.w,
                    height: 24.h,
                    child: Image.asset(AssetsManager.phoneIcon),
                  ),
                ),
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
          ],
        ),
      ),
    );
  }
}
