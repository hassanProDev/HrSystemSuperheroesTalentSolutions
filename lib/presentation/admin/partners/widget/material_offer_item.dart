import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/utils/helper_method.dart';
import 'package:superheros/route_manager.dart';

class MaterialOfferItem extends StatelessWidget {
  final String materials;

  const MaterialOfferItem({super.key, required this.materials});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text("Material", style: AppFont.blackRegular16),
        SizedBox(height: 4.h),
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, RouteManager.offerMaterialScreen);
          },

          child: Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
            elevation: 5,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(materials, style: AppFont.blackRegular16),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(onPressed: () {
                        HelperMethod.shareText(materials);
                      }, icon: Icon(Icons.share)),
                      IconButton(onPressed: () async{
                        await FlutterClipboard.copy(materials);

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
