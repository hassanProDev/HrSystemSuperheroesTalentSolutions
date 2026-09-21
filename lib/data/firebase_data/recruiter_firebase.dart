import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superheros/data/model/recruiter_model.dart';

class RecruiterFirebase {
  final recruiterFire = FirebaseFirestore.instance
      .collection("Recruiter")
      .withConverter<RecruiterModel>(
        fromFirestore: (snapshot, _) =>
            RecruiterModel.fromJson(snapshot.data()!),
        toFirestore: (recruiter, _) => recruiter.toJson(),
      );

  Future<void> addRecruiter(RecruiterModel recruiter) async {
    final docId = recruiterFire.doc();
    recruiter.docId = docId.id;
    await docId.set(recruiter);
  }
  Future<QuerySnapshot<RecruiterModel>> getRecruiter(String id){
    /// ToDo
    return recruiterFire.where(RecruiterModel.uidKey,isEqualTo: id).get();
  }

  Stream<QuerySnapshot<RecruiterModel>> getAllRecruiter() {
    return recruiterFire.snapshots();
  }


  Stream<QuerySnapshot<RecruiterModel>> getMyRecruiters(String id){
    return recruiterFire.where(id,isEqualTo: RecruiterModel.managerIdKey).snapshots();
  }

}
