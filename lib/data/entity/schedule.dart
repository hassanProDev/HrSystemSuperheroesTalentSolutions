import 'package:superheros/data/entity/recruiter.dart';
import 'package:superheros/data/entity/team_leader.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/model/candidate_model.dart';
import 'package:superheros/data/model/job_offer_model.dart';
import 'package:superheros/data/model/recruiter_model.dart';
import 'package:superheros/data/model/team_leader_model.dart';
import 'package:superheros/data/model/unit_manager_model.dart';
import 'candidate.dart';
import 'job_offer.dart';

class Schedule {
  DateTime scheduleDate;
  DateTime trainingDate;
  bool feedback;
  UnitManagerModel um;
  TeamLeaderModel tl;
  RecruiterModel recruiter;
  JobOfferModel offer;
  CandidateModel candidate;
  bool hasExp;
  String? docId;

  Schedule({
    required this.hasExp,
    required this.recruiter,
    required this.feedback,
    required this.scheduleDate,
    required this.tl,
    required this.trainingDate,
    required this.um,
    required this.offer,
    required this.candidate,
    this.docId,
  });
}
