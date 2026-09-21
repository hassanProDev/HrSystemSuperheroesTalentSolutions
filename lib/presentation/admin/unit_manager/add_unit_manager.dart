import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/auth/auth_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/firebase_data/user_auth.dart';
import 'package:superheros/data/model/unit_manager_model.dart';
import 'package:superheros/route_manager.dart';

class AddUnitManager extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController major = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // const AddUnitManager({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = BlocProvider.of<AuthCubit>(context);
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.newUM)),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Form(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 202.h),
                  GlobalTextFormField(hint: AppString.name, controller: name),
                  SizedBox(height: 10.h),
                  GlobalTextFormField(hint: AppString.mail, controller: email),
                  SizedBox(height: 10.h),
                  GlobalTextFormField(hint: AppString.phone, controller: phone),
                  SizedBox(height: 10.h),
                  GlobalTextFormField(hint: AppString.major, controller: major),
                  SizedBox(height: 30.h),
                  GlobalDrawerBtn(
                    color: ColorManager.primaryColor,
                    text: AppString.add,
                    onPressed: () async {
                      await authCubit.createUnitManagerAccount(
                        user: UnitManagerModel(
                          phone: phone.text,
                          name: name.text,
                          mail: email.text,
                          major: major.text,
                          password: "123456789",
                        ),
                        route: RouteManager.adminHomeScreen,
                      );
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
