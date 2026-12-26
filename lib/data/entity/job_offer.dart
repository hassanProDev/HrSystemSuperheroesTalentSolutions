class JobOffer {
  String? creatorId;
  String name;
  String language;
  String description;
  String materials;
  String location;
  String inerLocation;
  String inerMap;
  String workType;
  String experience;
  DateTime holdDate;
  String note;
  String partnerId;
  String? docId;
  String? salaryEx;






  JobOffer({
    this.creatorId,
    required this.location,
    required this.experience,
    required this.holdDate,
    required this.inerLocation,
    required this.name,
    required this.description,
    required this.language,
    required this.inerMap,
    required this.workType,
    required this.partnerId,
    this.materials='',
    this.note='',
    this.docId,
    this.salaryEx
  });
}
