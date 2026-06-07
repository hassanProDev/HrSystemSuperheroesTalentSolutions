import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/presentation/admin/partners/widget/offer_card_item.dart';

class OfferDescriptionScreen extends StatelessWidget {
  const OfferDescriptionScreen({super.key});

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
                Text("Description", style: AppFont.blackRegular16),
                Spacer(),
                IconButton(onPressed: () {}, icon: Icon(Icons.copy)),
                SizedBox(width: 16.w),
                IconButton(onPressed: () {}, icon: Icon(Icons.share)),
              ],
            ),
            SizedBox(height: 16.h),
            OfferCardItem(
              data: """"Teleperformance English🇬🇧  ⭐️ Job Details: - Nature of work: Call Center  ⭐️ Benefits: 💰 Salary up to 19K 🎓 Paid training 🩺 Medical and Social insurance 🚌 Transportation Provided 💪 Gym access 🛍️ Discounts in many shopping stores 📱 Line for minutes and internet 💶 KPIs paid in Euro, meaning your salary increases whenever the Euro rate changes  ⭐️ Requirements: 🇬🇧 B2/C1 English 🎓 Grads only  🇪🇬 Egyptians only 🔄 Flexibility with rotational shifts  ⭐️ Working Conditions: 📅 5 working days (2 days off) 🔄 Rotational Shifts, Shift for ladies ends at 2 AM maximum 📍 Job Location: 5th Settlement, New Cairo
          "Teleperformance English🇬🇧  ⭐️ Job Details: - Nature of work: Call Center  ⭐️ Benefits: 💰 Salary up to 19K 🎓 Paid training 🩺 Medical and Social insurance 🚌 Transportation Provided 💪 Gym access 🛍️ Discounts in many shopping stores 📱 Line for minutes and internet 💶 KPIs paid in Euro, meaning your salary increases whenever the Euro rate changes  ⭐️ Requirements: 🇬🇧 B2/C1 English 🎓 Grads only  🇪🇬 Egyptians only 🔄 Flexibility with rotational shifts  ⭐️ Working Conditions: 📅 5 working days (2 days off) 🔄 Rotational Shifts, Shift for ladies ends at 2 AM maximum 📍 Job Location: 5th Settlement, New Cairo
          """,
            ),
            SizedBox(height: 24.h,)
          ],
        ),
      ),
    );
  }
}
