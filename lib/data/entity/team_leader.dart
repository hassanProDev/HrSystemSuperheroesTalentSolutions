import 'package:superheros/data/entity/recruiter.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/model/recruiter_model.dart';
import 'package:superheros/data/model/unit_manager_model.dart';

class TeamLeader extends UnitManger {
  UnitManagerModel? manger;
  List<RecruiterModel>? recruiters;
  TeamLeader({
    super.uid,
    super.managerId,
    super.docId,
    required super.phone,
    required super.name,
    required super.mail,
    required super.major,
    required super.password,
    this.manger,
    this.recruiters
  });
}
