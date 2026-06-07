import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/presentation/admin/recruiter/widget/recruiter_data.dart';

import '../../../core/app_string.dart';

class RecruiterDetails extends StatelessWidget {
  const RecruiterDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppString.recruiter)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 44.w),
        child: Column(
          children: [
            SizedBox(height: 83.h),
            RecruiterData(
              name: "Hassan Ashraf Hassan",
              mail: "hassanashraf132001@gmail.com",
              phone: "01114898895",
              grad: "grads",
            ),
            SizedBox(height: 15.h),
            RecruiterData(
              name: "TL : Hassan Ashraf Hassan ",
              mail: "hassanashraf132001@gmail.com",
              phone: "0111489993",
            ),
            SizedBox(height: 15.h),
            RecruiterData(
              name: "UM : Hassan Ashraf Hassan ",
              mail: "hassanashraf132001@gmail.com",
              phone: "0111489993",
            ),
          ],
        ),
      ),      drawer: Drawer(
      child: Column(
        children: [
          SizedBox(height: 60.h),
          Text(AppString.setting, style: AppFont.grey22),
          SizedBox(height: 20.h),
          GlobalDrawerBtn(text: AppString.update,onPressed: (){},),
          GlobalDrawerBtn(text: AppString.delete,onPressed: (){},),
        ],
      ),
    )
    );

  }
}
