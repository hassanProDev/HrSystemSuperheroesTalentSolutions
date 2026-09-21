import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/team_leader/team_leader_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_list_tile.dart';
import 'package:superheros/core/widgets/global_listview.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/route_manager.dart';

class TeamLeaderScreen extends StatelessWidget {
  const TeamLeaderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<TeamLeaderCubit>().getAllLeaders();
    return BlocListener<TeamLeaderCubit, TeamLeaderState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.teamLeaders)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: BlocBuilder<TeamLeaderCubit, TeamLeaderState>(
            builder: (context, state) {

              if(state is GetTeamLeaderLoaded){
                return CircularProgressIndicator();
              }
              if (state is GetTeamLeaderSuccess) {
                return Column(
                  children: [
                    SizedBox(height: 32.h),
                    GlobalSearch(
                      onChanged: (v) {
                        context.read<TeamLeaderCubit>().searchLeaders(v);
                      },
                    ),
                    SizedBox(height: 38.h),
                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 8.h),
                        itemCount: state.leaders.length,
                        itemBuilder: (context, index) => GlobalListTile(
                          name: state.leaders[index].name,
                          mail: state.leaders[index].mail,
                          phone: state.leaders[index].phone,
                          directManager:state.leaders[index].manger?.name??"",
                          onTap: (context){
                            context.read<TeamLeaderCubit>().selectLeader(state.leaders[index]);
                            Navigator.pushNamed(context, RouteManager.teamLeaderDetails);
                          },
                        ),
                      ),
                    ),
                  ],
                );
              }
              return SizedBox();
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, RouteManager.addTeamLeader);
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}

// List<GlobalListTile> leaders = [
//   GlobalListTile(
//     phone: "",
//     name: "Hassan Ashraf Hassan Emam",
//     mail: "hassanashraf132001@gmail.com",
//     directManager: "U.M Taghreed Mamdoh",
//     onTap: (context) {
//       Navigator.pushNamed(context, RouteManager.teamLeaderDetails);
//     },
//   ),
// ];
