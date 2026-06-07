
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/presentation/admin/partners/widget/offer_card_item.dart';

class OfferMaterialScreen extends StatelessWidget {
  const OfferMaterialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TP")),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 18.h),
            Text(
              "English",
              style: AppFont.blackBold22,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 25.h),
            Row(
              children: [
                Text("Material", style: AppFont.blackRegular16),
                Spacer(),
                IconButton(onPressed: () {}, icon: Icon(Icons.copy)),
                SizedBox(width: 16.w),
                IconButton(onPressed: () {}, icon: Icon(Icons.share)),
              ],
            ),
            SizedBox(height: 16.h),
            OfferCardItem(
              data: """
              Structured Interview Questions – B2+ English Speakers ⸻  1. Introduction Questions  • Tell me a little about yourself. Example: I’m an easy-going person who works well with everyone. I enjoy being around different types of people and like to challenge myself to improve. • Can you tell us about your previous experiences? • Why did you leave your last job? • Why are you interested in the customer service representative field?  ⸻  2. Organizational & Personal Traits  • Are you an organized person? Example: I like to plan my tasks and prioritize them. This helps me produce high-quality work within deadlines. • Do you manage your time well? Example: I plan my week ahead. I’ve never missed a deadline or been late to work. • Do you work well under pressure? Example: I use pressure as motivation to work more efficiently. I stay calm and focused. • Are you good at dealing with change? Example: I adapt quickly and analyze new information to update plans accordingly. 
          """,
            ),
            SizedBox(height: 24.h,)
          ],
        ),
      ),
    );
  }
}
