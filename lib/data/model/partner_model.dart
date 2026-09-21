import 'package:superheros/data/entity/partner.dart';

class PartnerModel extends Partner {
  /// json key
  ///

  static const String nameKey = "nameKey";
  static const String creatorIdKey = "creatorIdKey";
  static const String docIdKey = "docIdKey";

  ///
  /// --------------
  PartnerModel({required super.name, super.docId, super.creatorId});

  PartnerModel.fromJson(Map<String, dynamic> json)
    : this(
        name: json[nameKey],
        docId: json[docIdKey],
        creatorId: json[creatorIdKey],
      );

  Map<String, dynamic> toJson() {
    return {nameKey: name, docIdKey: docId, creatorIdKey: creatorId};
  }
}
