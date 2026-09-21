import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/auth/auth_cubit.dart';
import 'package:superheros/business/unit_manager/unit_manager_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';
import 'package:superheros/data/model/team_leader_model.dart';
import 'package:superheros/route_manager.dart';

class AddTeamLeader extends StatelessWidget {
  AddTeamLeader({super.key});

  final TextEditingController name = TextEditingController();
  final TextEditingController mail = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController major = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.blue,
              content: Text(state.message),
            ),
          );
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.newTL)),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 202.h),
                  GlobalTextFormField(hint: AppString.name, controller: name),
                  SizedBox(height: 10.h),
                  GlobalTextFormField(hint: AppString.mail, controller: mail),
                  SizedBox(height: 10.h),
                  GlobalTextFormField(hint: AppString.phone, controller: phone),
                  SizedBox(height: 10.h),
                  GlobalTextFormField(hint: AppString.major, controller: major),
                  SizedBox(height: 30.h),
                  GlobalDrawerBtn(
                    color: ColorManager.primaryColor,
                    text: AppString.add,
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        await context.read<AuthCubit>().createTeamLeaderAccount(
                          user: TeamLeaderModel(
                            phone: phone.text,
                            name: name.text,
                            mail: mail.text,
                            major: major.text,
                            password: "password123",
                            managerId: FirebaseAuth.instance.currentUser!.uid,
                            manger: context.read<UnitManagerCubit>().myAcc,
                          ),
                          route: RouteManager.adminHomeScreen,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
