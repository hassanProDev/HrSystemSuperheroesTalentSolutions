import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:superheros/data/entity/candidate.dart';
import 'package:superheros/data/firebase_data/candidate_firebase.dart';
import 'package:superheros/data/firebase_data/onhold_candidate_firebase.dart';
import 'package:superheros/data/model/candidate_model.dart';

part 'candidate_state.dart';

class CandidateCubit extends Cubit<CandidateState> {
  CandidateCubit() : super(CandidateInitial());

  CandidateFirebase candidateFire = CandidateFirebase();

  List<CandidateModel>candidates=[];
  List<CandidateModel>filtered=[];

  void addCandidate(CandidateModel candidate){
    emit(AddCandidateLoaded());
    try{
      candidateFire.addCandidate(candidate);
  emit(AddCandidateSuccess());

    }catch(e){
      emit(AddCandidateFailure(e.toString()));
    }
  }

  void getAllCandidates() {
    try {
      emit(GetCandidatesLoaded());
      candidateFire.getAllCandidates().listen((v) {
        candidates =v.docs.map((e)=>e.data()).toList();
        filtered=List.from(candidates);
        emit(GetCandidatesSuccess(candidates: filtered,message: "fetch all Candidates success."));
      });
    } on Exception catch (e) {
      emit(GetCandidatesFailure(e.toString()));
    }
  }

  void getMyCandidates(String id) {
    try {
      emit(GetCandidatesLoaded());
      candidateFire.getMyCandidates(id).listen((v) {
        candidates =v.docs.map((e)=>e.data()).toList();
        filtered=List.from(candidates);
        emit(GetCandidatesSuccess(candidates: filtered,message: "fetch all Candidates success."));
      });
    } on Exception catch (e) {
      emit(GetCandidatesFailure(e.toString()));
    }
  }


  void searchCandidates(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      filtered = List.from(candidates);
    } else {
      filtered = candidates.where((candidate) {
        return candidate.name.toLowerCase().contains(searchQuery) ||
            candidate.mail.toLowerCase().contains(searchQuery) ||
            candidate.phone.toLowerCase().contains(searchQuery);
      }).toList();
    }

    emit(GetCandidatesSuccess(candidates: filtered,message: "search success"));
  }

  Candidate? selectedCandidate;
  void selectCandidate(Candidate candidate) {
    selectedCandidate =candidate;
  }



  ////////////////// on Hold Candidate ///////////////////////


  OnHoldCandidateFirebase onHoldCandidateFirebase=OnHoldCandidateFirebase();

  List<CandidateModel>onHoldCandidates=[];
  List<CandidateModel>filteredOnHold=[];

  void addOnHoldCandidate(CandidateModel candidate){
    emit(AddCandidateLoaded());
    try{
      candidateFire.addCandidate(candidate);
  emit(AddCandidateSuccess());

    }catch(e){
      emit(AddCandidateFailure(e.toString()));
    }
  }

  void getAllOnHoldCandidates() {
    try {
      emit(GetCandidatesLoaded());
      candidateFire.getAllCandidates().listen((v) {
        onHoldCandidates =v.docs.map((e)=>e.data()).toList();
        filteredOnHold=List.from(onHoldCandidates);
        emit(GetCandidatesSuccess(candidates: filteredOnHold,message: "fetch all Candidates success."));
      });
    } on Exception catch (e) {
      emit(GetCandidatesFailure(e.toString()));
    }
  }

  void getMyOnHoldCandidates(String id) {
    try {
      emit(GetCandidatesLoaded());
      candidateFire.getMyCandidates(id).listen((v) {
        onHoldCandidates =v.docs.map((e)=>e.data()).toList();
        filteredOnHold=List.from(onHoldCandidates);
        emit(GetCandidatesSuccess(candidates: filteredOnHold,message: "fetch all Candidates success."));
      });
    } on Exception catch (e) {
      emit(GetCandidatesFailure(e.toString()));
    }
  }


  void searchOnHoldCandidates(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      filteredOnHold = List.from(onHoldCandidates);
    } else {
      filteredOnHold = onHoldCandidates.where((candidate) {
        return candidate.name.toLowerCase().contains(searchQuery) ||
            candidate.mail.toLowerCase().contains(searchQuery) ||
            candidate.phone.toLowerCase().contains(searchQuery);
      }).toList();
    }

    emit(GetCandidatesSuccess(candidates: filteredOnHold,message: "search success"));
  }

  Candidate? selectedOnHoldCandidate;
  void selectOnHoldCandidate(Candidate candidate) {
    selectedCandidate =candidate;
  }


}
