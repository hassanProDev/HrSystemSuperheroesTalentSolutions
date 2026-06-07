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

class PartnerOfferScreen extends StatelessWidget {
  const PartnerOfferScreen({super.key});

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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, RouteManager.addDescription);
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            SizedBox(height: 62.h),
            Text(AppString.status, style: AppFont.grey22),
            SizedBox(height: 20.h),
            GlobalDrawerBtn(
              text: AppString.active,
              onPressed: () {
                Navigator.pop(context);
                showDatePicker(
                  context: context,
                  firstDate: DateTime.now().add(Duration(days: -7)),
                  lastDate: DateTime.now().add(Duration(days: 730)),
                );
              },
              color: ColorManager.activeGreenColor,
            ),
            GlobalDrawerBtn(
              text: AppString.onHold,
              onPressed: () {},
              color: ColorManager.redColor,
            ),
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

List<HomeItem> offers = [
  HomeItem(
    title: "English",
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.offerDetails);
    },
  ),
  HomeItem(title: "English chat", onTap: (context) {}),
  HomeItem(title: "Spanish", onTap: (context) {}),
  HomeItem(title: "German", onTap: (context) {}),
  HomeItem(title: "italy", onTap: (context) {}),
  HomeItem(title: "french", onTap: (context) {}),
];
