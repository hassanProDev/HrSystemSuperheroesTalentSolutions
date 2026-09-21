import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/recruiter/recruiter_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/presentation/admin/recruiter/widget/recruiter_data.dart';

import '../../../core/app_string.dart';

class RecruiterDetails extends StatelessWidget {
  const RecruiterDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final recruiter= context.read<RecruiterCubit>();
    return Scaffold(
      appBar: AppBar(title: Text(AppString.recruiter)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 44.w),
        child: Column(
          children: [
            SizedBox(height: 83.h),
            RecruiterData(
              name:recruiter.selectedRecruiter?.name?? "Hassan Ashraf Hassan",
              mail:recruiter.selectedRecruiter?.mail?? "hassanashraf132001@gmail.com",
              phone:recruiter.selectedRecruiter?.phone?? "01114898895",
              grad:recruiter.selectedRecruiter?.major?? "grads",
            ),
            SizedBox(height: 15.h),
            RecruiterData(
              name:recruiter.selectedRecruiter?.leader?.name?? "TL : Hassan Ashraf Hassan ",
              mail: recruiter.selectedRecruiter?.leader?.mail??"hassanashraf132001@gmail.com",
              phone:recruiter.selectedRecruiter?.leader?.phone?? "0111489993",
            ),
            SizedBox(height: 15.h),
            RecruiterData(
              name:recruiter.selectedRecruiter?.unitManger?.name?? "UM : Hassan Ashraf Hassan ",
              mail: recruiter.selectedRecruiter?.unitManger?.mail??"hassanashraf132001@gmail.com",
              phone:recruiter.selectedRecruiter?.unitManger?.phone?? "0111489993",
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
