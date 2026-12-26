import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/partner/partner_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';
import 'package:superheros/data/model/partner_model.dart';

class AddPartner extends StatelessWidget {
  AddPartner({super.key});

  final TextEditingController name = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<PartnerCubit, PartnerState>(
      listener: (context, state) {
        if(state is AddPartnerSuccess){
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.partner)),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 340.h),
                  GlobalTextFormField(
                    hint: AppString.partner,
                    controller: name,
                  ),
                  SizedBox(height: 14.h),
                  GlobalDrawerBtn(
                    color: ColorManager.primaryColor,
                    text: AppString.add,
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.read<PartnerCubit>().addPartner(
                          PartnerModel(
                            name: name.text,
                            creatorId: FirebaseAuth.instance.currentUser!.uid,
                          ),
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
