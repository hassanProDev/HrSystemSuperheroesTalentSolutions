import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/recruiter/recruiter_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/data/entity/team_leader.dart';
import 'package:superheros/data/model/team_leader_model.dart';
import 'package:superheros/presentation/admin/recruiter/widget/recruiter_data.dart';
import 'package:superheros/presentation/admin/team_lead/widget/team_leader_data.dart';
import 'package:superheros/presentation/admin/unit_manager/widget/unit_manager_data.dart';

import '../../../core/app_string.dart';

class RecruiterDetails extends StatelessWidget {
  const RecruiterDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final recruiter = context.read<RecruiterCubit>();
    return BlocListener<RecruiterCubit, RecruiterState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.recruiter)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 44.w),
          child: Column(
            children: [
              SizedBox(height: 83.h),
              RecruiterData(recruiter: recruiter.selectedRecruiter!),
              SizedBox(height: 15.h),
              TeamLeaderData(
                teamLeader:
                    recruiter.selectedRecruiter!.leader ??
                    TeamLeaderModel(
                      phone: "phone",
                      name: "",
                      mail: "mail",
                      major: "major",
                      password: "password",
                    ),
              ),
              SizedBox(height: 15.h),
              UnitManagerData(
                unitManger: recruiter.selectedRecruiter!.unitManger!,
              ),
            ],
          ),
        ),
        drawer: Drawer(
          child: Column(
            children: [
              SizedBox(height: 60.h),
              Text(AppString.setting, style: AppFont.grey22),
              SizedBox(height: 20.h),
              GlobalDrawerBtn(text: AppString.update, onPressed: () {}),
              GlobalDrawerBtn(text: AppString.delete, onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
