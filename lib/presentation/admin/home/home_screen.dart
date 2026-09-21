import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/unit_manager/unit_manager_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_gridview.dart';
import 'package:superheros/presentation/admin/home/widget/home_items.dart';
// import 'package:restart_app/restart_app.dart';
// import 'package:restart_app_example/restart_checks.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<UnitManagerCubit>().getMyAcc(FirebaseAuth.instance.currentUser!.uid);
    // context.read<TeamLeaderCubit>().getMyAcc(FirebaseAuth.instance.currentUser!.uid);
    // context.read<UnitManagerCubit>().getMyAcc(FirebaseAuth.instance.currentUser!.uid);
    return BlocListener<UnitManagerCubit, UnitManagerState>(
  listener: (context, state) {
    if(state is GetManagerSuccess){
      final manager=context.read<UnitManagerCubit>().myAcc;
      print("manager xxxxx = ${manager}");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.blue,
          content: Text(state.message),
        ),
      );
    }

    if(state is GetManagerFailure){

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.blue,
          content: Text(state.error),
        ),
      );
    }
  },
  child: Scaffold(
      appBar: AppBar(title: Text(AppString.appName)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            SizedBox(height: 170.h),
            GlobalGridview(widgets: homeItems),
          ],
        ),
      ),
      drawer: Drawer(backgroundColor: Colors.white,child: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GlobalDrawerBtn(text: AppString.blockRec,onPressed: (){}),
          GlobalDrawerBtn(text: AppString.blockTL,onPressed: (){},),
          GlobalDrawerBtn(text: AppString.blockUM,onPressed: (){},),
          GlobalDrawerBtn(text: AppString.logOut,color: ColorManager.redColor,onPressed: (){
            FirebaseAuth.instance.signOut();
            _restartApp();
          },),
        ],
      ),),
    ),
);
  }
}

  Future<void> _restartApp() async {
    // await _runRestart(
    //   pendingMessage: 'Restart requested with Restart.restartApp()',
    //   restart: Restart.restartApp,
    // );
  }