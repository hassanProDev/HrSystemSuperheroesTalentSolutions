import 'package:superheros/data/entity/schedule.dart';

class ScheduleModel extends Schedule {
  /// json key

  static const String ownerIdKey = "ownerIdKey";
  static const String offerKey = "offerKey";
  static const String hasExpKey = "hasExpKey";
  static const String recruiterKey = "recruiterKey";
  static const String feedbackKey = "feedbackKey";
  static const String scheduleDateKey = "scheduleDateKey";
  static const String tlKey = "tlKey";
  static const String trainingDateKey = "trainingDateKey";
  static const String umKey = "umKey";
  static const String candidateKey = "candidateKey";
  static const String docIdKey = "docIdKey";

  /// -----------------
  ScheduleModel({
    required super.hasExp,
    required super.recruiter,
    required super.feedback,
    required super.scheduleDate,
    required super.tl,
    required super.trainingDate,
    required super.um,
    required super.offer,
    required super.candidate,
    super.docId,
  });

  ScheduleModel.fromJson(Map<String, dynamic> json)
    : this(
        hasExp: json[hasExpKey],
        recruiter: json[recruiterKey],
        feedback: json[feedbackKey],
        scheduleDate: json[scheduleDateKey],
        tl: json[tlKey],
        trainingDate: json[trainingDateKey],
        um: json[umKey],
        offer: json[offerKey],
        candidate: json[candidateKey],
        docId: json[docIdKey],
      );

  Map<String, dynamic> toJson() {
    return {
      hasExpKey: hasExpKey,
      candidateKey: candidate.toJson(),
      offerKey: offer.toJson(),
    };
  }
}
