import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/job_offer/job_offer_cubit.dart';
import 'package:superheros/business/partner/partner_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/data/model/job_offer_model.dart';
import 'package:superheros/presentation/admin/partners/add_description.dart';
import 'package:superheros/presentation/admin/partners/add_material.dart';
import 'package:superheros/presentation/admin/partners/add_offer_details.dart';

class AddOffer extends StatelessWidget {
  AddOffer({super.key});

  TextEditingController description = TextEditingController();
  TextEditingController material = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController language = TextEditingController();
  TextEditingController interviewLocation = TextEditingController();
  TextEditingController interviewAddress = TextEditingController();
  TextEditingController offerHoldDate = TextEditingController();
  TextEditingController requiredEx = TextEditingController();
  TextEditingController workType = TextEditingController();
  TextEditingController workAddress = TextEditingController();
  TextEditingController salaryEx = TextEditingController();
  TextEditingController note = TextEditingController();
  DateTime? holdDate;

  final offerForm = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<JobOfferCubit>();
    return BlocListener<JobOfferCubit, JobOfferState>(
      listener: (context, state) {
        if(state is AddJobOfferSuccess){
          Navigator.pop(context);
          cubit.changeIndex(-2);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text("TP Offer")),
        body: BlocBuilder<JobOfferCubit, JobOfferState>(
          builder: (context, state) {
            return Form(key: offerForm,
              child: Column(
                children: [
                  Expanded(
                    child: [
                       AddDescription(description: description),
                      AddMaterial(material: material),
                       AddOfferDetails(
                          name: name,
                          language: language,
                          interviewLocation: interviewLocation,
                          interviewAddress: interviewAddress,
                          offerHoldDate: offerHoldDate,
                          requiredEx: requiredEx,
                          workType: workType,
                          workAddress: workAddress,
                          salaryEx: salaryEx,
                          note: note,
                         onTap: () {
                           showDatePicker(
                             context: context,
                             initialDate: DateTime.now(),
                             firstDate: DateTime.now(),
                             lastDate: DateTime.now().add(
                               const Duration(days: 365),
                             ),
                           ).then((value) {
                             if (value == null) return;
                             holdDate = value;
                             offerHoldDate.text =
                             "${value.day} - ${value.month} - ${value.year}";
                           });
                         },
                      ),
                    ][cubit.offerIndex],
                  ),
                  Padding(
                    padding:  EdgeInsets.symmetric(vertical: 16.h,horizontal: 16.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        cubit.offerIndex > 0
                            ? Row(
                              children: [
                                GlobalDrawerBtn(
                                    text: AppString.back,
                                    onPressed: () {
                                      cubit.changeIndex(-1);
                                    },
                                    color: ColorManager.primaryColor,
                                  ),SizedBox(width: 18.w,)
                              ],
                            )
                            : SizedBox(),
                        cubit.offerIndex < 2
                            ? GlobalDrawerBtn(
                                text: AppString.next,
                                color: ColorManager.primaryColor,
                                onPressed: () {
                                  if (cubit.offerIndex == 0 &&
                                      description.text!='') {
                                    cubit.changeIndex(1);
                                    print(cubit.offerIndex);
                                  } else if (cubit.offerIndex == 1 &&
                                      material.text!='') {
                                    cubit.changeIndex(1);
                                  }
                                },
                              )
                            : SizedBox(),
                        cubit.offerIndex == 2
                            ? GlobalDrawerBtn(
                                text: AppString.add,
                                onPressed: () {
                                  if (offerForm.currentState!.validate()) {
                                    cubit.addJobOffer(
                                      JobOfferModel(creatorId: FirebaseAuth.instance.currentUser!.uid,
                                        location:workAddress.text,
                                        experience: requiredEx.text,
                                        holdDate: holdDate??DateTime.now(),
                                        inerLocation:interviewAddress.text ,
                                        name: name.text,
                                        note: note.text,
                                        materials: material.text,
                                        description: description.text,
                                        language: language.text,
                                        inerMap: interviewLocation.text,
                                        workType: workType.text,
                                        salaryEx: salaryEx.text,
                                        partnerId: context.read<PartnerCubit>().selectedPartner!.docId!,
                                      ),
                                    );
                                  }
                                },
                                color: ColorManager.primaryColor,
                              )
                            : SizedBox(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
