import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_list_tile.dart';
import 'package:superheros/core/widgets/global_listview.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/route_manager.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.schedule)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w),
        child: Column(
          children: [
            SizedBox(height: 32.h),
            GlobalSearch(),
            SizedBox(height: 38.h),
          Expanded(
            child: ListView.separated(separatorBuilder: (context,index)=>SizedBox(height: 8.h,),
              itemCount: schedules.length,
              itemBuilder: (context, index) => schedules[index],
            ),
          )
            // GlobalListview(widgets: schedules),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, RouteManager.addSchedule);
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
      drawer: Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GlobalDrawerBtn(
              text: AppString.scheduleSheet,
              color: Colors.white,
              onPressed: () {},
              style: AppFont.blackRegular16,
            ),
            GlobalDrawerBtn(
              text: AppString.allSchedule,
              color: ColorManager.lightPinkColor,
              onPressed: () {},
              style: AppFont.blackRegular16,
            ),
          ],
        ),
      ),
    );
  }
}

List<GlobalListTile> schedules = [
  GlobalListTile(phone: "",
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.scheduleDetails);
    },
    name: "Hassan Ashraf Hassan Emam",
    mail: "hassanashraf132001@gmail.com",
    clientOrLang: "TP",
    language: "English",
    dateOrLocation: "13 - 2 - 2001",
  ),


];
