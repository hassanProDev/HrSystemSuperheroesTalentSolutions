import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:superheros/business/unit_manager/unit_manager_cubit.dart';
import 'package:superheros/data/entity/team_leader.dart';
import 'package:superheros/data/firebase_data/teamleader_firebase.dart';
import 'package:superheros/data/model/team_leader_model.dart';

part 'team_leader_state.dart';

class TeamLeaderCubit extends Cubit<TeamLeaderState> {
  TeamLeaderCubit() : super(TeamLeaderInitial());

  TeamLeadFirebase teamLeadFirebase = TeamLeadFirebase();

  List<TeamLeader> allLeaders = [];
  List<TeamLeader> filtered = [];

  void addTeamLead(TeamLeaderModel teamLead) {
    emit(AddTeamLeaderLoaded());

    try {
      teamLeadFirebase.addTeamLead(teamLead);
      emit(AddTeamLeaderSuccess(message: "Team Leader Added"));
    } catch (e) {
      emit(AddTeamLeaderFailure(e.toString()));
    }
  }

  void getAllLeaders() {
    emit(GetTeamLeaderLoaded());
    try {
      teamLeadFirebase.getAllLeaders().listen((v) {
        allLeaders = v.docs.map((e) => e.data()).toList();
        filtered = List.from(allLeaders);
        emit(GetTeamLeaderSuccess(message: "Get Leaders Success", leaders: filtered));
      });
    } catch (e) {
      emit(GetTeamLeaderFailure(e.toString()));
    }
  }

  void getMyLeaders(String id) {
    emit(GetTeamLeaderLoaded());
    try {
      teamLeadFirebase.getMyLeaders(id).listen((v) {
        allLeaders = v.docs.map((e) => e.data()).toList();
        filtered = List.from(allLeaders);
        emit(GetTeamLeaderSuccess(message: "Get Leaders Success", leaders: []));
      });
    } catch (e) {
      emit(GetTeamLeaderFailure(e.toString()));
    }
  }

  void searchLeaders(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      filtered = List.from(allLeaders);
    } else {
      filtered = allLeaders.where((leader) {
        return leader.name.toLowerCase().contains(searchQuery) ||
            leader.mail.toLowerCase().contains(searchQuery) ||
            leader.phone.toLowerCase().contains(searchQuery);
      }).toList();
    }

    emit(GetTeamLeaderSuccess(leaders: filtered, message: "search success"));
  }

  TeamLeader? selectedTeamLeader;

  void selectLeader(TeamLeader leader) {
    selectedTeamLeader = leader;
  }

  TeamLeaderModel? myAcc;

  void getMyAcc(String uid) {
    emit(GetManagerLoading());
    try {
      teamLeadFirebase.getTeamLeader(uid).then((v) {
        myAcc = v.docs.first.data();
        emit(GetManagerSuccess("get manager success"));
      });
    } on Exception catch (e) {
      emit(GetManagerFailure(e.toString()));
    }
  }
}
