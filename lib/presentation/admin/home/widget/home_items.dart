import 'package:flutter/material.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/home_item.dart';

import 'package:superheros/route_manager.dart';

List<HomeItem> homeItems = [
  HomeItem(
    title: AppString.um,
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.unitManagerScreen);
    },
  ),
  HomeItem(
    title: AppString.tl,
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.teamLeaderScreen);
    },
  ),
  HomeItem(
    title: AppString.partners,
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.partnerScreen);
    },
  ),
  HomeItem(
    title: AppString.recruiters,
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.recruiterScreen);
    },
  ),
  HomeItem(
    title: AppString.schedule,
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.scheduleScreen);
    },
  ),
  HomeItem(
    title: AppString.onHold,
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.onHoldScreen);
    },
  ),
];
