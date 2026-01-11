class MyDataItem {
  final String title;
  final String description;

  MyDataItem({required this.title, required this.description});
}

class PatientData {
  String? id;
  String? name;
  int? age;
  String? gender;
  String? diagnosis;
  String? address;
  String? phone;
  String? photo;

  PatientData({
    this.id,
    this.name,
    this.age,
    this.gender,
    this.diagnosis,
    this.address,
    this.phone,
    this.photo,
  });
}
