import 'package:superheros/data/entity/team_leader.dart';
import 'package:superheros/data/model/team_leader_model.dart';

class UnitManger {
  String? docId;
  String name;
  String phone;
  String mail;
  String major;
  String password;
  List<TeamLeaderModel>? leaders;
  // double commission;
  // DateTime firstCommission;
  // double totalCommission;

  UnitManger({
    this.docId,
    required this.phone,
    required this.name,
    required this.mail,
    required this.major,
    required this.password,this.leaders
    // required this.commission,
    // required this.totalCommission,
    // required this.firstCommission,
  });
}
