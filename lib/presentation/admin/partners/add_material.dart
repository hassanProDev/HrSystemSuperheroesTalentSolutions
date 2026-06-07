import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';
import 'package:superheros/route_manager.dart';

class AddMaterial extends StatelessWidget {
  const AddMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TP Offer")),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 46.h),
            Expanded(
              child: Scrollbar(
                child:  TextFormField(
                  maxLines: null,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: AppString.materials,
                  ),
                ),
              ),
            ),
            SizedBox(height: 30.h),
            GlobalDrawerBtn(
              text: AppString.next,
              color: ColorManager.primaryColor,
              onPressed: () {
                Navigator.pushNamed(context, RouteManager.addOffer);
              },
            ),            SizedBox(height: 30.h),

          ],
        ),
      ),
    );
  }
}
