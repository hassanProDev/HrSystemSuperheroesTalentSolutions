import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_gridview.dart';
import 'package:superheros/presentation/admin/home/widget/home_items.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.appName)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            SizedBox(height: 170.h),
            GlobalGridview(widgets: homeItems),
          ],
        ),
      ),
      drawer: Drawer(backgroundColor: Colors.white,child: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GlobalDrawerBtn(text: AppString.blockRec,onPressed: (){}),
          GlobalDrawerBtn(text: AppString.blockTL,onPressed: (){},),
          GlobalDrawerBtn(text: AppString.blockUM,onPressed: (){},),
          GlobalDrawerBtn(text: AppString.logOut,color: ColorManager.redColor,onPressed: (){},),
        ],
      ),),
    );
  }
}
