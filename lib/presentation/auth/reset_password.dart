import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/auth/auth_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';

class ResetPassword extends StatelessWidget {
   ResetPassword({super.key});
final formKey=GlobalKey<FormState>();
TextEditingController controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.appName)),
        body: BlocListener<AuthCubit, AuthState>(
  listener: (context, state) {
    // TODO: implement listener
    if(state is ResetPasswordSuccess){
      Navigator.pop(context);
    }
  },
  child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child:
            Form(key: formKey,
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 340.h),
                   GlobalTextFormField(hint: AppString.email,controller: controller,),
                  SizedBox(height: 14.h),
                   GlobalDrawerBtn(
                    color: ColorManager.primaryColor,
                    text: AppString.resetPassword,
                    onPressed: () {
                      if(formKey.currentState!.validate()){
                        BlocProvider.of<AuthCubit>(context).resetPassword(controller.text);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
),
      ),
    );
  }
}
