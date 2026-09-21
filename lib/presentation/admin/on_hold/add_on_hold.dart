import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/candidate/candidate_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_text_form_field.dart';
import 'package:superheros/data/model/candidate_model.dart';

class AddOnHold extends StatelessWidget {
  AddOnHold({super.key});

  final TextEditingController name = TextEditingController();
  final TextEditingController mail = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController nationality = TextEditingController();
  final TextEditingController nationalId = TextEditingController();
  final TextEditingController birthDay = TextEditingController();
  final TextEditingController note = TextEditingController();
  bool grad = false;
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<CandidateCubit, CandidateState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      child: Scaffold(
        appBar: AppBar(title: const Text(AppString.onHold)),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 120.h),
                GlobalTextFormField(hint: AppString.name),
                SizedBox(height: 10.h),
                GlobalTextFormField(hint: AppString.mail),
                SizedBox(height: 10.h),
                GlobalTextFormField(
                  hint: AppString.phone,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10.h),
                GlobalTextFormField(hint: AppString.nationality),
                SizedBox(height: 10.h),
                GlobalTextFormField(
                  hint: AppString.nationalId,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10.h),
                SizedBox(
                  width: 80.w,
                  child: SwitchListTile(
                    value: grad,
                    onChanged: (v) {
                      grad = !v;
                    },
                    title: Text(AppString.grads, style: AppFont.blackRegular16),
                  ),
                ),

                SizedBox(height: 10.h),
                GlobalTextFormField(
                  hint: AppString.birthDay,
                  enabled: false,
                  suffixIcon: true,
                ),
                SizedBox(height: 10.h),
                GlobalTextFormField(hint: AppString.note, maxLines: 3),
                SizedBox(height: 24.h),
                GlobalDrawerBtn(
                  text: AppString.add,
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      context.read<CandidateCubit>().addOnHoldCandidate(
                          CandidateModel(recruiterId: FirebaseAuth.instance
                              .currentUser!.uid,
                              nationalId: nationalId.text,
                              birth: DateTime.now(),//TODO Imortant to change
                              faculty: "",
                              gradState: grad ? "Grad" : "Under Grade",
                              mail: mail.text,
                              military//TODO Imortant to change
                              :true,
                              name: name.text,
                              nationality: nationality.text,
                              phone: phone.text));
                      Navigator.pop(context);
                    }
                  },
                  color: ColorManager.primaryColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
