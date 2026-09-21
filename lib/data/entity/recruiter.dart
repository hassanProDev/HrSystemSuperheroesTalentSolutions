import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/model/team_leader_model.dart';
import 'package:superheros/data/model/unit_manager_model.dart';

class Recruiter extends UnitManger {
  UnitManagerModel? unitManger;
  TeamLeaderModel? leader;


  Recruiter({super.uid,
    super.managerId,
    super.docId,
    required super.phone,
    required super.name,
    required super.mail,
    required super.major,
    required super.password,
    this.unitManger,
    this.leader,
  });
}
