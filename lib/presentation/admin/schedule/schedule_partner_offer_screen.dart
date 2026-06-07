import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_gridview.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/core/widgets/home_item.dart';
import 'package:superheros/route_manager.dart';

class SchedulePartnerOfferScreen extends StatelessWidget {
  const SchedulePartnerOfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.offer)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            SizedBox(height: 32.h),
            GlobalSearch(),
            SizedBox(height: 32.h),
            GlobalGridview(widgets: offers),
          ],
        ),
      ),
    );
  }
}

List<HomeItem> offers = [
  HomeItem(
    title: "English",
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.scheduleOfferDetails);
    },
  ),
  HomeItem(title: "English chat", onTap: (context) {}),
  HomeItem(title: "Spanish", onTap: (context) {}),
  HomeItem(title: "German", onTap: (context) {}),
  HomeItem(title: "italy", onTap: (context) {}),
  HomeItem(title: "french", onTap: (context) {}),
];
