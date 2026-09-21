class Candidate {
  String recruiterId;
  String? docId;
  String name; // Quadruple name
  String phone; // Phone number
  String faculty; // Faculty and university
  String mail; // Email
  String gradState; // Graduation status
  bool military; // Military statues
  String nationality; // nationality.
  String nationalId; // nationality.
  String? note; // nationality.
  int? age; // Age
  DateTime birth; // Date of birth
  Candidate({
    required this.recruiterId,
    this.note,
    required this.nationalId,
    this.docId,
     this.age,
    required this.birth,
    required this.faculty,
    required this.gradState,
    required this.mail,
    required this.military,
    required this.name,
    required this.nationality,
    required this.phone,
  });
}
