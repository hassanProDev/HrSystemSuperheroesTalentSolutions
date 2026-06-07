import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/auth/auth_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';
import 'package:superheros/data/firebase_data/user_auth.dart';
import 'package:superheros/route_manager.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  final formKey = GlobalKey<FormState>();

  // const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<AuthCubit>(context);
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        // TODO: implement listener
        if (state is LoginSuccess ) {
          Navigator.pushNamed(context, state.route);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.appName)),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 260.h),
                  GlobalTextFormField(hint: AppString.email, controller: email),
                  SizedBox(height: 10.h),
                  GlobalTextFormField(
                    hint: AppString.password,
                    controller: password,
                  ),
                  SizedBox(height: 10.h),
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        RouteManager.resetPasswordScreen,
                      );
                    },
                    child: Text(
                      AppString.forgetPassword,
                      style: AppFont.cyan16,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  GlobalDrawerBtn(
                    color: ColorManager.primaryColor,
                    text: AppString.login,
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        await cubit.login(
                          emailAddress: email.text,
                          password: password.text,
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
