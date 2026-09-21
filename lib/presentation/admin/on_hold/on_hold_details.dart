import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/candidate/candidate_cubit.dart';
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
    final onHold=context.read<CandidateCubit>();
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
                recruiterId: "",
                  nationalId:onHold.selectedOnHoldCandidate?.nationalId?? "342354657890787",
                  birth: onHold.selectedOnHoldCandidate?.birth??DateTime.now(),
                  faculty: onHold.selectedOnHoldCandidate?.nationalId??"faculty of MIS",
                  gradState:onHold.selectedOnHoldCandidate?.gradState?? "Grad",
                  mail:onHold.selectedOnHoldCandidate?.mail?? "hassanashraf132001@gmail.com",
                  military:onHold.selectedOnHoldCandidate?.military?? true,
                  name:onHold.selectedOnHoldCandidate?.name?? "Hassan Ashraf Hassan",
                  nationality:onHold.selectedOnHoldCandidate?.nationality?? "Egyption",
                  phone: onHold.selectedOnHoldCandidate?.phone??"012345678909",
                  age:onHold.selectedOnHoldCandidate?.age?? 15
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
            Text(onHold.selectedOnHoldCandidate?.note??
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
