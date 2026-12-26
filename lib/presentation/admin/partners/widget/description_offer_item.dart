import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/utils/helper_method.dart';
import 'package:superheros/route_manager.dart';

class DescriptionOfferItem extends StatelessWidget {
  final String salary;
  final String typeOfWork;
  final String location;
  final String description;

  const DescriptionOfferItem({
    super.key,
    required this.salary,
    required this.location,
    required this.typeOfWork,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(AppString.description, style: AppFont.blackRegular16),
        SizedBox(height: 4.h),
        InkWell(
          onTap: (){
            Navigator.pushNamed(context, RouteManager.offerDescriptionScreen);
          },
          child: Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
            elevation: 5,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(salary, style: AppFont.blackRegular16),
                      IconButton(onPressed: () {
                        HelperMethod.shareText(description);
                      }, icon: Icon(Icons.share)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(location, style: AppFont.blackRegular16),
                      SizedBox(width: 28.w),
                      Text(location, style: AppFont.blackRegular16),
                      Spacer(),
                      IconButton(onPressed: () async{
                        await FlutterClipboard.copy(description);

                      }, icon: Icon(Icons.copy)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
