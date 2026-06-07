import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_list_tile.dart';
import 'package:superheros/core/widgets/global_listview.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/route_manager.dart';

class TeamLeaderScreen extends StatelessWidget {
  const TeamLeaderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.teamLeaders)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w),
        child: Column(
          children: [
            SizedBox(height: 32.h),
            GlobalSearch(),
            SizedBox(height: 38.h),
            GlobalListview(widgets: leaders),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, RouteManager.addTeamLeader);
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

List<GlobalListTile> leaders = [
  GlobalListTile(phone: "",
    name: "Hassan Ashraf Hassan Emam",
    mail: "hassanashraf132001@gmail.com",
    directManager: "U.M Taghreed Mamdoh",
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.teamLeaderDetails);
    },
  ),

];
