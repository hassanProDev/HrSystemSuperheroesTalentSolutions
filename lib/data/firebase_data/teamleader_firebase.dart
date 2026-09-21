import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superheros/data/model/team_leader_model.dart';

class TeamLeadFirebase {
  final teamLeadFire = FirebaseFirestore.instance
      .collection("TeamLead")
      .withConverter(
        fromFirestore: (snapshot, _) =>
            TeamLeaderModel.fromJson(snapshot.data()!),
        toFirestore: (teamLead, _) => teamLead.toJson(),
      );

  Future<void> addTeamLead(TeamLeaderModel teamLead)async{
    final docId=teamLeadFire.doc();
    teamLead.docId= docId.id;
  await  docId.set(teamLead);
  }

  Future<QuerySnapshot<TeamLeaderModel>> getTeamLeader(String id){


    return teamLeadFire.where(TeamLeaderModel.uidKey,isEqualTo:id).get();
  }

  Stream<QuerySnapshot<TeamLeaderModel>> getAllLeaders(){
    return teamLeadFire.snapshots();
  }

  Stream<QuerySnapshot<TeamLeaderModel>> getMyLeaders(String id ){
    return teamLeadFire.where(id,isEqualTo: "managerIdKey").snapshots();
  }

  void updateLeaders(TeamLeaderModel teamLeader){
    
  }

}
