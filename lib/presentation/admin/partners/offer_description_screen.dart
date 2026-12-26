import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/job_offer/job_offer_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/utils/helper_method.dart';
import 'package:superheros/presentation/admin/partners/widget/offer_card_item.dart';

class OfferDescriptionScreen extends StatelessWidget {
  const OfferDescriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<JobOfferCubit>().selectedOffer;
    return Scaffold(
      appBar: AppBar(title: Text(cubit!.name)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 18.h),
            Text(
              cubit.language,
              style: AppFont.blackBold22,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 25.h),
            Row(
              children: [
                Text("Description", style: AppFont.blackRegular16),
                Spacer(),
                IconButton(onPressed: () async{
                  await FlutterClipboard.copy(cubit.description);
                }, icon: Icon(Icons.copy)),
                SizedBox(width: 16.w),
                IconButton(onPressed: () {
                  HelperMethod.shareText(cubit.description);
                }, icon: Icon(Icons.share)),
              ],
            ),
            SizedBox(height: 16.h),
            OfferCardItem(
              data:
              cubit.description,
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
