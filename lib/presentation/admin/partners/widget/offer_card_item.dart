
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OfferCardItem extends StatelessWidget {
  final String data;
  const OfferCardItem({super.key,required this.data});

  @override
  Widget build(BuildContext context) {
    return
      Expanded(
        child: SingleChildScrollView(
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.r),
          ),
          child:
          Padding(padding: EdgeInsets.all(16.w),
          child: Text(data),),
        ),
            ),
      );
  }
}
