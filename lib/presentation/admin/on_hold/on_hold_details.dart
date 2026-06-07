import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/data/entity/candidate.dart';
import 'package:superheros/presentation/admin/schedule/widget/candidate_data.dart';
import 'package:superheros/route_manager.dart';

class OnHoldDetails extends StatelessWidget {
  const OnHoldDetails({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.onHold)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 66.h),
            CandidateData(
              candidate: Candidate(
                  nationalId: "342354657890787",
                  birth: DateTime.now(),
                  faculty: "faculty of MIS",
                  gradState: "Grad",
                  mail: "hassanashraf132001@gmail.com",
                  military: true,
                  name: "Hassan Ashraf Hassan",
                  nationality: "Egyption",
                  phone: "012345678909",
                  age: 15
              ),
            ),
            SizedBox(height: 40.h),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: ColorManager.primaryColor),
                onPressed: () {
                  Navigator.pushNamed(context, RouteManager.schedulePartner);
                },
                child: Text(AppString.schedule, style: AppFont.white16),
              ),
            ),
            SizedBox(height: 28.h),
            Text(
              AppString.note,
              style: AppFont.blackRegular16,
              textAlign: TextAlign.start,
            ),
            SizedBox(height: 6.h),
            Text(
              "B1 asd asd kjcxzbcn hjkgj jkhnm, ",
              style: AppFont.grey16,
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ),
    );
  }
}
