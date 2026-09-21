import 'package:superheros/data/entity/team_leader.dart';
import 'package:superheros/data/model/recruiter_model.dart';

class TeamLeaderModel extends TeamLeader {
  /// json key
  ///
  static const String uidKey = "uidKey";
  static const String managerIdKey = "managerIdKey";
  static const String phoneKey = "phoneKey";
  static const String nameKey = "nameKey";
  static const String mailKey = "mailKey";
  static const String majorKey = "majorKey";
  static const String passwordKey = "passwordKey";
  static const String recruitersKey = "recruitersKey";
  static const String docIdKey = "docIdKey";
  static const String mangerKey = "mangerKey";

  ///
  /// ------------------
  TeamLeaderModel({
    super.uid,
    super.managerId,
    required super.phone,
    required super.name,
    required super.mail,
    required super.major,
    required super.password,
    super.docId,
    super.manger,
    super.recruiters,
  });

  TeamLeaderModel.fromJson(Map<String, dynamic> json)
      : this(
    uid: json[uidKey],
    managerId: json[managerIdKey],
    phone: json[phoneKey],
    name: json[nameKey],
    mail: json[mailKey],
    major: json[majorKey],
    password: json[passwordKey],
    recruiters:List.from(json[recruitersKey]).map((e)=>RecruiterModel.fromJson(e)).toList(),
    docId: json[docIdKey],
    manger: json[mangerKey]
  );

  Map<String,dynamic>toJson(){
    return {
      uidKey:uid,
      managerIdKey:managerId,
      phoneKey:phone,
      nameKey:name,
      mailKey:mail,
      majorKey:major,
      passwordKey:password,
      recruitersKey:recruiters?.map((e)=>e.toJson()).toList()??[],
      docIdKey:docId,
      mangerKey:manger?.toJson()
    };
  }
}
