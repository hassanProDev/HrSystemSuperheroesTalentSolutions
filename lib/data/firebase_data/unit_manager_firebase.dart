// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:superheros/data/model/unit_manager_model.dart';
//
// class UnitManagerFirebase {
//   final unitManagerCol = FirebaseFirestore.instance
//       .collection("unitManagers")
//       .withConverter<UnitManagerModel>(
//         fromFirestore: (snapshot, _) =>
//             UnitManagerModel.fromJson(snapshot.data()!),
//         toFirestore: (manager, _) => manager.toJson(),
//       );
//
//   Future<void> addManager(UnitManagerModel unitManager) async {
//     final doc = unitManagerCol.doc();
//     unitManager.docId = doc.id;
//     await doc.set(unitManager);
//   }
//
//   Stream<QuerySnapshot<UnitManagerModel>> getAllManagers() {
//     return unitManagerCol.snapshots();
//   }
//   Future<DocumentSnapshot<UnitManagerModel>> getCandidate(String id) {
//     return unitManagerCol.doc(id).get();
//   }
//   Future<void> updateManager(UnitManagerModel unitManager) async {
//     await unitManagerCol.doc(unitManager.docId).update(unitManager.toJson());
//   }
//
//   Future<void> deleteManager(UnitManagerModel unitManager) async {
//     await unitManagerCol.doc(unitManager.docId).delete();
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/model/unit_manager_model.dart';

class UnitManagerFirebase {
  final _collection = FirebaseFirestore.instance
      .collection("unitManagers")
      .withConverter<UnitManagerModel>(
    fromFirestore: (snapshot, _) =>
        UnitManagerModel.fromJson(snapshot.data()!),
    toFirestore: (manager, _) => manager.toJson(),
  );

  Stream<QuerySnapshot<UnitManagerModel>> getAllManagers() {
    return _collection.snapshots();
  }

  Future<void> addManager(UnitManagerModel unitManager) async {
    final doc = _collection.doc();
    unitManager.docId = doc.id;
    await doc.set(unitManager);
  }

  Future<QuerySnapshot<UnitManagerModel>> getManager(String id) {
    print("uid from your method is equal == $id");
    print("uid from your method is equal == $id");
    return _collection.where(UnitManagerModel.uidKey,isEqualTo: id).get();
  }

  Future<void> updateManager(UnitManagerModel unitManager) async {
    await _collection.doc(unitManager.docId).update(unitManager.toJson());
  }

  Future<void> deleteManager(UnitManagerModel unitManager) async {
    await _collection.doc(unitManager.docId).delete();
  }

}