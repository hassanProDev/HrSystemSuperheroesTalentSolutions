import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GlobalGridview extends StatelessWidget {
  List<Widget>? widgets;

  GlobalGridview({super.key, this.widgets});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 36.w,
          mainAxisSpacing: 18.h,
        ),
        itemCount: widgets?.length,
        itemBuilder: (context, index) => widgets?[index],
      ),
    );
  }
}
