import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superheros/data/model/unit_manager_model.dart';

class UnitManagerFirebase {
  final unitManagerCol = FirebaseFirestore.instance
      .collection("unitManagers")
      .withConverter<UnitManagerModel>(
        fromFirestore: (snapshot, _) =>
            UnitManagerModel.fromJson(snapshot.data()!),
        toFirestore: (manager, _) => manager.toJson(),
      );

  Future<void> addManager(UnitManagerModel unitManager) async {
    final doc = unitManagerCol.doc();
    unitManager.docId = doc.id;
    await doc.set(unitManager);
  }

  Stream<QuerySnapshot<UnitManagerModel>> getAllManagers() {
    return unitManagerCol.snapshots();
  }
  Future<DocumentSnapshot<UnitManagerModel>> getCandidate(String id) {
    return unitManagerCol.doc(id).get();
  }
  Future<void> updateManager(UnitManagerModel unitManager) async {
    await unitManagerCol.doc(unitManager.docId).update(unitManager.toJson());
  }

  Future<void> deleteManager(UnitManagerModel unitManager) async {
    await unitManagerCol.doc(unitManager.docId).delete();
  }
}
