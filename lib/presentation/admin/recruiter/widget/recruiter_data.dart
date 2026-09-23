import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/assets_manager.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/utils/helper_method.dart';
import 'package:superheros/data/entity/recruiter.dart';

  

class RecruiterData extends StatelessWidget {
  // final String name;
  // final String phone;
  // final String mail;
  // final String? grad;
  final Recruiter  recruiter  ; 
  
  const RecruiterData({
    super.key,
    // required this.name,
    // required this.mail,
    // required this.phone,
    required this.recruiter , 
    this.grad,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: ColorManager.lightPinkColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 15.h),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(recruiter . name, style: AppFont.blackRegular16),
                Text(recruiter. phone, style: AppFont.grey14),
                Text(recruiter . mail, style: AppFont.grey14),
                // Text("Candidates: 0", style: AppFont.grey14),
                // Text("Team Leaders: 0", style: AppFont.grey14),
                // Text("Recruiters: 0", style: AppFont.grey14),
                // Text("Recruiters of Unit: 0", style: AppFont.grey14),
              ],
            ),
            Column(mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () async  {

                    await  HelperMethod.openPhone(phone :  recruiter .phone );
                  },
                  icon: SizedBox(
                    width: 24.w,
                    height: 24.h,
                    child: Image.asset(AssetsManager.phoneIcon),
                  ),
                ),
                IconButton(
                  onPressed: () async {
                    await  HelperMethod.openWhatsapp(phone :  recruiter.phone );
                  },
                  icon: SizedBox(
                    width: 24.w,
                    height: 24.h,
                    child: Image.asset(AssetsManager.whatsappIcon),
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
