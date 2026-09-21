import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:superheros/data/entity/recruiter.dart';
import 'package:superheros/data/firebase_data/recruiter_firebase.dart';
import 'package:superheros/data/model/recruiter_model.dart';

part 'recruiter_state.dart';

class RecruiterCubit extends Cubit<RecruiterState> {
  RecruiterCubit() : super(RecruiterInitial());

  RecruiterFirebase recruiterFire = RecruiterFirebase();

  List<Recruiter> allRecruiters = [];

  List<Recruiter> filtered = [];

  void addRecruiter(RecruiterModel recruiter) {
    emit(AddRecruiterSuccess());
    try {
      recruiterFire.addRecruiter(recruiter);
      emit(AddRecruiterSuccess());
    } catch (e) {
      emit(AddRecruiterFailure(e.toString()));
    }
  }

  void getAllRecruiter() {
    emit(GetAllRecruiterLoaded());
    try {
      recruiterFire.getAllRecruiter().listen((v) {
        allRecruiters = v.docs.map((e) => e.data()).toList();

        filtered = List.from(allRecruiters);
        emit(
          GetAllRecruiterSuccess(
            allRecruiters: filtered,
            message: "Get All Recruiter Success",
          ),
        );
      });
    } catch (e) {
      emit(GetAllRecruiterFailure(e.toString()));
    }
  }

  void searchRecruiter(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      filtered = List.from(allRecruiters);
    } else {
      filtered = allRecruiters.where((recruiter) {
        return recruiter.name.toLowerCase().contains(searchQuery) ||
            recruiter.mail.toLowerCase().contains(searchQuery) ||
            recruiter.phone.toLowerCase().contains(searchQuery);
      }).toList();
    }

    emit(
      GetAllRecruiterSuccess(
        allRecruiters: filtered,
        message: "search success",
      ),
    );
  }


  Recruiter? selectedRecruiter;

  void selectRecruiter(Recruiter recruiter){
    selectedRecruiter=recruiter;
  }

  Recruiter? myAcc;

  void getMyAcc(String uid){
    recruiterFire.getRecruiter(uid).then((v){
      myAcc=v.docs.first.data();
    });
  }

}
