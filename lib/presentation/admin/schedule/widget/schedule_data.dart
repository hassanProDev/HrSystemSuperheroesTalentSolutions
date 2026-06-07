import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/assets_manager.dart';

class ScheduleData extends StatelessWidget {
  final String partner;
  final String language;
  final String date;
  final String time;
  final String location;
  final String address;

  const ScheduleData({
    super.key,
    required this.partner,
    required this.language,
    required this.date,
    required this.time,
    required this.location,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(partner, style: AppFont.blackMedium16),
            Text(language, style: AppFont.grey14),
            Text(date, style: AppFont.blackMedium16),
            Text(time, style: AppFont.blackMedium16),
            Row(
              children: [
                Text(address, style: AppFont.blackMedium16),
                IconButton(
                  onPressed: () {},
                  icon: SizedBox(
                    width: 44.w,
                    height: 44.h,
                    child: Image.asset(
                      AssetsManager.locationIcon,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
