import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superheros/data/model/schedule_model.dart';

class ScheduleFirebase {
  final scheduleFire = FirebaseFirestore.instance
      .collection("schedule")
      .withConverter<ScheduleModel>(
        fromFirestore: (snapshot, _) =>
            ScheduleModel.fromJson(snapshot.data()!),
        toFirestore: (schedule, _) => schedule.toJson(),
      );

  void addSchedule(ScheduleModel schedule) {
    final docId = scheduleFire.doc();
    schedule.docId = docId.id;
    docId.set(schedule);
  }

  Stream<QuerySnapshot<ScheduleModel>> getAllSchedules() {
    return scheduleFire.snapshots();
  }

  Stream<QuerySnapshot<ScheduleModel>> getMySchedules(String id) {
    return scheduleFire
        .where(id, isEqualTo: ScheduleModel.ownerIdKey)
        .snapshots();
  }
}
