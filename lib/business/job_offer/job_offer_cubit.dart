import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
import 'package:superheros/data/entity/job_offer.dart';
import 'package:superheros/data/firebase_data/job_offer_firebase.dart';
import 'package:superheros/data/model/job_offer_model.dart';

part 'job_offer_state.dart';

class JobOfferCubit extends Cubit<JobOfferState> {
  JobOfferCubit() : super(JobOfferInitial());
  JobOfferFirebase jobOfferFire = JobOfferFirebase();
  List<JobOfferModel> allOffers = [];
  List<JobOfferModel> filter = [];

  /////////////////////////////// inputs /////////////////////////////////

  TextEditingController description = TextEditingController();
  TextEditingController material = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController language = TextEditingController();
  TextEditingController salaryEx = TextEditingController();
  TextEditingController number = TextEditingController();
  TextEditingController interviewAddress = TextEditingController();
  TextEditingController interviewLocation = TextEditingController();
  TextEditingController workType = TextEditingController();
  TextEditingController workAddress = TextEditingController();
  TextEditingController offerHoldDate = TextEditingController();
  TextEditingController note = TextEditingController();
  TextEditingController requiredEx = TextEditingController();

  ///////////////////////////////////////////////////////////////////////

  void addJobOffer(String partnerId) {
    emit(AddJobOfferLoading());
    try {
      jobOfferFire.addOffer(
        JobOfferModel(
          creatorId: FirebaseAuth.instance.currentUser!.uid,
          note: note.text,
          materials: material.text,
          location: interviewAddress.text,
          experience: requiredEx.text,
          holdDate: DateTime.now(),
          inerLocation: interviewLocation.text,
          name: name.text,
          description: description.text,
          language: language.text,
          inerMap: interviewLocation.text,
          workType: workType.text,
          partnerId: partnerId,
        ),
      );
      emit(AddJobOfferSuccess("offer added success"));
    } on Exception catch (e) {
      emit(AddJobOfferFailure(e.toString()));
    }
  }

  void getAllOffers() {
    emit(GetAllJobOfferLoading());
    try {
      jobOfferFire.getAllOffers().listen((v) {
        allOffers = v.docs.map((e) => e.data()).toList();
        emit(
          GetAllJobOfferSuccess(
            message: "Get all offer success",
            allJobOffers: allOffers,
          ),
        );
      });
    } on Exception catch (e) {
      emit(GetAllJobOfferFailure(e.toString()));
    }
  }

  void searchOffer(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      filter = List.from(allOffers);
    } else {
      filter = allOffers.where((schedule) {
        return schedule.name.toLowerCase().contains(searchQuery) ||
            schedule.language.toLowerCase().contains(searchQuery);
      }).toList();
    }
  }
  JobOfferModel? selectedOffer;
  void selectOffer(JobOfferModel offer){
    selectedOffer=offer;
  }
}
