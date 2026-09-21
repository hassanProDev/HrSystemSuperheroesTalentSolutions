import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:superheros/data/model/partner_model.dart';

class PartnerFirebase {
  final partnerFire = FirebaseFirestore.instance
      .collection("partner")
      .withConverter<PartnerModel>(
        fromFirestore: (snapshot, _) => PartnerModel.fromJson(snapshot.data()!),
        toFirestore: (partner, _) => partner.toJson(),
      );
  
  void addPartner(PartnerModel partner){
    final docId =partnerFire.doc();
    partner.docId = docId.id;
    docId.set(partner);
  }
  
  Stream<QuerySnapshot<PartnerModel>> getAllPartners(){
    return partnerFire.snapshots();
  }

  Stream<QuerySnapshot<PartnerModel>> getMyPartners(String id) {
    return partnerFire.where(id,isEqualTo: PartnerModel.creatorIdKey).snapshots();
  }
}
