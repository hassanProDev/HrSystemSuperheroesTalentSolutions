import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/model/team_leader_model.dart';

class UnitManagerModel extends UnitManger {
  /// json key
  ///
  static const String phoneKey = "phoneKey";
  static const String nameKey = "nameKey";
  static const String mailKey = "mailKey";
  static const String majorKey = "majorKey";
  static const String passwordKey = "passwordKey";
  static const String leadersKey = "leadersKey";
  static const String docIdKey = "docIdKey";
  static const String uidKey = "uidKey";


  ///
  /// ------------------
  UnitManagerModel({
    super.uid,
    required super.phone,
    required super.name,
    required super.mail,
    required super.major,
    required super.password,
    super.leaders,
    super.docId,
  });

  UnitManagerModel.fromJson(Map<String, dynamic> json)
    : this(
    uid: json[uidKey],
        phone: json[phoneKey],
        name: json[nameKey],
        mail: json[mailKey],
        major: json[majorKey],
        password: json[passwordKey],
        leaders:List.from(json[leadersKey]).map((e)=>TeamLeaderModel.fromJson(e)).toList(),
        docId: json[docIdKey],
      );

  Map<String,dynamic>toJson(){
    return {
      uidKey:uid,
      phoneKey:phone,
      nameKey:name,
      mailKey:mail,
      majorKey:major,
      passwordKey:password,
      leadersKey:leaders?.map((e)=>e.toJson()).toList()??[],
      docIdKey:docId
    };
  }
}
