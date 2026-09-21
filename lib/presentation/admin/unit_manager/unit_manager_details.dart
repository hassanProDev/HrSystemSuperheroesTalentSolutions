import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/unit_manager/unit_manager_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/presentation/admin/unit_manager/widget/unit_manager_data.dart';

class UnitManagerDetails extends StatelessWidget {
  const UnitManagerDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit=context.read<UnitManagerCubit>();
    return BlocBuilder<UnitManagerCubit, UnitManagerState>(
      builder: (context, state) {

        return Scaffold(
          appBar: AppBar(title: Text(AppString.unitManager)),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 44.w),
            child: Column(
              children: [
                SizedBox(height: 83.h),
                  UnitManagerData(
                    unitManger: UnitManger(
                      phone: cubit.selectedUnitManger!.phone,
                      name: cubit.selectedUnitManger!.name,
                      mail: cubit.selectedUnitManger!.mail,
                      major: cubit.selectedUnitManger!.major,
                      password: "password",
                    ),
                  ),
              ],
            ),
          ),
          drawer: Drawer(
            child: Column(
              children: [
                SizedBox(height: 60.h),
                Text(AppString.setting, style: AppFont.grey22),
                SizedBox(height: 20.h),
                GlobalDrawerBtn(text: AppString.update, onPressed: () {}),
                GlobalDrawerBtn(text: AppString.delete, onPressed: () {}),
              ],
            ),
          ),
        );
      },
    );
  }
}
