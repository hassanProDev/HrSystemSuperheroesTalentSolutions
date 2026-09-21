import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superheros/data/model/candidate_model.dart';

class OnHoldCandidateFirebase {
  final candidateCol = FirebaseFirestore.instance
      .collection("onhold_candidates")
      .withConverter<CandidateModel>(
        fromFirestore: (snapshot, _) =>
            CandidateModel.fromJson(snapshot.data()!),
        toFirestore: (candidate, _) => candidate.toJson(),
      );

  Future<void> addCandidate(CandidateModel candidate) async {
    final doc = candidateCol.doc();
    candidate.docId = doc.id;
    await doc.set(candidate);
  }

  Stream<QuerySnapshot<CandidateModel>> getAllCandidates() {
    return candidateCol.snapshots();
  }
  Stream<QuerySnapshot<CandidateModel>> getMyCandidates(String id) {
    return candidateCol.where("recruiterIdKey",isEqualTo: id).snapshots();
  }

  Future<DocumentSnapshot<CandidateModel>> getCandidate(String id) {
    return candidateCol.doc(id).get();
  }

  Future<void> updateCandidate(CandidateModel candidate) async {
    await candidateCol.doc(candidate.docId).update(candidate.toJson());
  }

  Future<void> deleteCandidate(CandidateModel candidate) async {
    await candidateCol.doc(candidate.docId).delete();
  }
}
