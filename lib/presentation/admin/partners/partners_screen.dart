import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_gridview.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/core/widgets/home_item.dart';
import 'package:superheros/route_manager.dart';

class PartnersScreen extends StatelessWidget {
  const PartnersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.partners)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            SizedBox(height: 32.h),
            GlobalSearch(),
            SizedBox(height: 32.h),
            GlobalGridview(widgets: partners,),
          ],
        ),
      ),floatingActionButton: FloatingActionButton(
      onPressed: () {
        Navigator.pushNamed(context, RouteManager.addPartner);
      },
      child: Icon(Icons.add, color: Colors.white),
    ),
    );
  }
}

List<HomeItem> partners = [
  HomeItem(title: "TP", onTap: (context) {
    Navigator.pushNamed(context, RouteManager.partnerOfferScreen);
  }),
  HomeItem(title: "O4U", onTap: (context) {}),
  HomeItem(title: "Outsourcing Skills", onTap: (context) {}),
  HomeItem(title: "Concentrix", onTap: (context) {}),
  HomeItem(title: "Leadbull", onTap: (context) {}),
  HomeItem(title: "TTC", onTap: (context) {}),
];
