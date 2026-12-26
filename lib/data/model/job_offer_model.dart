import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superheros/data/entity/job_offer.dart';

class JobOfferModel extends JobOffer {
  /// json key
  ///
  ///
  static const String creatorIdKey = "creatorIdKey";
  static const String locationKey = "locationKey";
  static const String docIdKey = "docIdKey";
  static const String experienceKey = "experienceKey";
  static const String holdDateKey = "holdDateKey";
  static const String inerLocationKey = "inerLocationKey";
  static const String nameKey = "nameKey";
  static const String descriptionKey = "descriptionKey";
  static const String languageKey = "languageKey";
  static const String inerMapKey = "inerMapKey";
  static const String workTypeKey = "workTypeKey";
  static const String partnerIdKey = "partnerIdKey";
  static const String materialsKey = "materialsKey";
  static const String noteKey = "noteKey";
  static const String salaryExKey = "salaryExKey";

  ///
  /// -------------
  JobOfferModel({
    super.creatorId,
    required super.location,
    required super.experience,
    required super.holdDate,
    required super.inerLocation,
    required super.name,
    required super.description,
    required super.language,
    required super.inerMap,
    required super.workType,
    required super.partnerId,
    super.materials,
    super.note,
    super.docId,
    super.salaryEx,
  });

  JobOfferModel.fromJson(Map<String, dynamic> json)
    : this(
        creatorId: json[creatorIdKey],
        location: json[locationKey],
        experience: json[experienceKey],
        holdDate: (json[holdDateKey] as Timestamp).toDate(),
        inerLocation: json[inerLocationKey],
        name: json[nameKey],
        description: json[descriptionKey],
        language: json[languageKey],
        inerMap: json[inerMapKey],
        workType: json[workTypeKey],
        partnerId: json[partnerIdKey],
        materials: json[materialsKey],
        note: json[noteKey],
        docId: json[docIdKey],
        salaryEx: json[salaryExKey],
      );

  Map<String, dynamic> toJson() {
    return {
      creatorIdKey: creatorId,
      locationKey: location,
      experienceKey: experience,
      holdDateKey: holdDate,
      inerLocationKey: inerLocation,
      nameKey: name,
      descriptionKey: description,
      languageKey: language,
      inerMapKey: inerMap,
      workTypeKey: workType,
      partnerIdKey: partnerId,
      materialsKey: materials,
      noteKey: note,
      docIdKey: docId,
      salaryExKey: salaryEx,
    };
  }
}
