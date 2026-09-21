import 'package:superheros/data/entity/candidate.dart';

class CandidateModel extends Candidate {
  /// json key
  ///
  static const String noteKey = "noteKey";
  static const String recruiterIdKey = "recruiterIdKey";
  static const String docIdKey = "docIdKey";
  static const String ageKey = "ageKey";
  static const String phoneKey = "phoneKey";
  static const String nationalityKey = "nationalityKey";
  static const String nameKey = "nameKey";
  static const String militaryKey = "militaryKey";
  static const String mailKey = "mailKey";
  static const String gradStateKey = "gradStateKey";
  static const String facultyKey = "facultyKey";
  static const String birthKey = "birthKey";
  static const String nationalIdKey = "nationalIdKey";

  ///
  /// -------------
  CandidateModel({
    required super.recruiterId,
    required super.nationalId,
    required super.birth,
    required super.faculty,
    required super.gradState,
    required super.mail,
    required super.military,
    required super.name,
    required super.nationality,
    required super.phone,
    super.age,
    super.docId,
    super.note,
  });

  CandidateModel.fromJson(Map<String, dynamic> json)
    : this(
    recruiterId: json[recruiterIdKey],
        nationalId: json[nationalIdKey],
        birth: json[birthKey],
        faculty: json[facultyKey],
        gradState: json[gradStateKey],
        mail: json[mailKey],
        military: json[militaryKey],
        name: json[nameKey],
        nationality: json[nationalityKey],
        phone: json[phoneKey],
        age: json[ageKey],
        docId: json[docIdKey],
        note: json[noteKey],
      );

  Map<String, dynamic> toJson() {
    return {
      recruiterIdKey:recruiterId,
      nationalIdKey: nationalId,
      birthKey: birth,
      facultyKey: faculty,
      gradState: gradStateKey,
      mailKey: mail,
      militaryKey: military,
      nameKey: name,
      nationalityKey: nationality,
      phoneKey: phone,
      ageKey: age,
      docIdKey: docId,
      noteKey: note,
    };
  }
}
