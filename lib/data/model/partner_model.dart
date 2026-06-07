import 'package:superheros/data/entity/partner.dart';

class PartnerModel extends Partner {
  /// json key
  ///
  static const String nameKey = "nameKey";
  static const String docIdKey = "docIdKey";

  ///
  /// --------------
  PartnerModel({required super.name, super.docId});

  PartnerModel.fromJson(Map<String, dynamic> json)
    : this(name: json[nameKey], docId: json[docIdKey]);

  Map<String, dynamic> toJson() {
    return {nameKey: name, docIdKey: docId};
  }
}
