import 'dart:convert';

import 'package:superheros/data/entity/recruiter.dart';
import 'package:superheros/data/model/team_leader_model.dart';
import 'package:superheros/data/model/unit_manager_model.dart';

class RecruiterModel extends Recruiter {
  /// json key
  ///
  static const String phoneKey = "phoneKey";
  static const String nameKey = "nameKey";
  static const String mailKey = "mailKey";
  static const String majorKey = "majorKey";
  static const String passwordKey = "passwordKey";
  static const String docIdKey = "docIdKey";
  static const String unitMangerKey = "unitMangerKey";
  static const String leaderKey = "leaderKey";

  ///
  /// ------------------
  RecruiterModel({
    required super.phone,
    required super.name,
    required super.mail,
    required super.major,
    required super.password,
    super.docId,
    super.leader,
    super.unitManger,

  });

  RecruiterModel.fromJson(Map<String, dynamic> json)
      : this(
      phone: json[phoneKey],
      name: json[nameKey],
      mail: json[mailKey],
      major: json[majorKey],
      password: json[passwordKey],
      unitManger: UnitManagerModel.fromJson(jsonDecode(json[unitMangerKey])),
      docId: json[docIdKey],
      leader: TeamLeaderModel.fromJson(jsonDecode(json[leaderKey])),
  );

  Map<String,dynamic>toJson(){
    return {
      phoneKey:phone,
      nameKey:name,
      mailKey:mail,
      majorKey:major,
      passwordKey:password,
      unitMangerKey:unitManger?.toJson(),
      leaderKey:leader?.toJson(),
      docIdKey:docId,
    };
  }
}
