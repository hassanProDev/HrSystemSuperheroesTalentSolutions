
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';

class HomeItem extends StatelessWidget {
  final String title;
  final  Function(BuildContext context) onTap;
  const HomeItem({super.key,required this.title,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: (){
        onTap(context);
      },
      child: Card(
        color: Colors.white,
        elevation: 5.sp,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.sp)
        ),
        child: Center(child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(title,style: AppFont.blackBold24,),
        )),
      ),
    );
  }
}
