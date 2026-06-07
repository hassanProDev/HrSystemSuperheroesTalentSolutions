import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/assets_manager.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:url_launcher/url_launcher.dart';

class GlobalListTile extends StatelessWidget {
  final String name;
  final String mail;
  final String phone;
  final String? directManager;
  final String? clientOrLang;
  final String? language;
  final String? dateOrLocation;
  final Function(BuildContext context)? onTap;

  const GlobalListTile({
    super.key,
    this.onTap,
    required this.name,
    required this.mail,
    required this.phone,
    this.directManager,
    this.clientOrLang,
    this.language,
    this.dateOrLocation,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap!(context);
      },
      child: Container(
        padding: EdgeInsets.all(16.sp),

        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: Offset(0, 4), // shadow position
            ),
          ],
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(width: 0.1.sp),
        ),
        child:Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(name, style: AppFont.blackMedium16),
                    Text(mail, style: AppFont.grey14),
                    directManager != null
                        ? Text(directManager ?? "", style: AppFont.grey14)
                        : Container(color: Colors.red, child: SizedBox()),
                  ],
                ),
                Spacer(),
                IconButton(
                  onPressed: () async{
                    Uri uri=Uri.parse('tel:$phone');

                     await launchUrl(uri);

                  },
                  icon: SizedBox(
                    width: 24.w,
                    height: 24.h,
                    child: Image.asset(
                      AssetsManager.phoneIcon,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ],
            ),
            (clientOrLang != null || language != null || dateOrLocation != null)
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      clientOrLang != null
                          ? Text(clientOrLang ?? "", style: AppFont.grey14)
                          : SizedBox(),
                      language != null
                          ? Text(language ?? "", style: AppFont.grey14)
                          : SizedBox(),
                      dateOrLocation != null
                          ? Text(dateOrLocation ?? "", style: AppFont.grey14)
                          : SizedBox(),
                    ],
                  )
                : SizedBox(),
          ],
        ),
      ),
    );
  }
}
