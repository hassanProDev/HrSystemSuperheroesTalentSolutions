import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/data/entity/candidate.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/model/unit_manager_model.dart';
import 'package:superheros/presentation/admin/recruiter/widget/recruiter_data.dart';
import 'package:superheros/presentation/admin/schedule/widget/candidate_data.dart';
import 'package:superheros/presentation/admin/schedule/widget/schedule_data.dart';
import 'package:superheros/presentation/admin/team_lead/widget/team_leader_data.dart';
import 'package:superheros/presentation/admin/unit_manager/widget/unit_manager_data.dart';

class ScheduleDetails extends StatelessWidget {
  const ScheduleDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.schedule)),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Text(AppString.pending, style: AppFont.blackBold22),
              SizedBox(height: 20.h),
              ScheduleData(
                partner: "Teleperformance",
                language: "English",
                date: "Sunday, 13/2/2001",
                time: "02:00 AM to 12:00 PM",
                location: "location",
                address: "261 al maadi, cairo, egypt,asdas asas",
              ),
              SizedBox(height: 15.h),

              CandidateData(
                candidate: Candidate(
                  recruiterId: "",
                  nationalId: "342354657890787",
                  birth: DateTime.now(),
                  faculty: "faculty of MIS",
                  gradState: "Grad",
                  mail: "hassanashraf132001@gmail.com",
                  military: true,
                  name: "Hassan Ashraf Hassan",
                  nationality: "Egyption",
                  phone: "012345678909",
                  age: 15,
                ),
              ),
              SizedBox(height: 15.h),
              RecruiterData(
                name: "Hassan Ashraf Hassan",
                mail: "hassanashraf132001@gmail.com",
                phone: "01234567887",
              ),
              SizedBox(height: 15.h),
              TeamLeaderData(
                name: "Hassan Ashraf Hassan",
                mail: "hassanashraf132001@gmail.com",
                phone: "01234567887",
              ),
              SizedBox(height: 15.h),
              UnitManagerData(
                unitManger: UnitManger(
                  phone: "01234567887",
                  name: "Hassan Ashraf Hassan",
                  mail: "hassanashraf132001@gmail.com",
                  major: "major",
                  password: "password",
                ),
              ),
            ],
          ),
        ),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            SizedBox(height: 62.h),
            Text(AppString.status, style: AppFont.grey22),
            SizedBox(height: 20.h),
            GlobalDrawerBtn(
              text: AppString.accepted,
              onPressed: () {},
              color: ColorManager.activeGreenColor,
            ),
            GlobalDrawerBtn(
              text: AppString.rejected,
              onPressed: () {},
              color: ColorManager.redColor,
            ),
            GlobalDrawerBtn(text: AppString.pending, onPressed: () {}),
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
