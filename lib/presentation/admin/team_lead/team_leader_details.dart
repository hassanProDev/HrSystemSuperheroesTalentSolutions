import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/team_leader/team_leader_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/presentation/admin/team_lead/widget/team_leader_data.dart';

class TeamLeaderDetails extends StatelessWidget {
  const TeamLeaderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final leader=context.read<TeamLeaderCubit>();
    return Scaffold(
      appBar: AppBar(title: Text(AppString.teamLeader)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 44.w),
        child: Column(
          children: [
            SizedBox(height: 83.h),
            TeamLeaderData(
              name: leader.selectedTeamLeader?.name??"",
              mail: leader.selectedTeamLeader?.mail??"",
              phone: leader.selectedTeamLeader?.phone??"",
              grad: leader.selectedTeamLeader?.major??"",
            ),
            SizedBox(height: 15.h),
            TeamLeaderData(
              name:leader.selectedTeamLeader?.manger?.name?? "Hassan Ashraf Hassan Emam",
              mail: leader.selectedTeamLeader?.manger?.mail??"hassanashraf132001@gmail.com",
              phone: leader.selectedTeamLeader?.manger?.phone??"0111489993",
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
            GlobalDrawerBtn(text: AppString.update,onPressed: (){},),
            GlobalDrawerBtn(text: AppString.delete,onPressed: (){},),
          ],
        ),
      ),
    );
  }
}
