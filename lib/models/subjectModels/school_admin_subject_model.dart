class SchoolAdminSubjectModel {
  String? id;
  String? name;
  String? subjectCode;
  String? colorCode;

  SchoolAdminSubjectModel({
    this.id,
    this.name,
    this.subjectCode,
    this.colorCode,
  });

  SchoolAdminSubjectModel.fromJson(Map<String, dynamic> json) {
    if(json['subjectId'] != null) {
      id = json['subjectId']['_id'];
    }
    name = json['subjectName'];
    subjectCode = json['subjectCode'];
    colorCode = json['colorCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subjectName'] = name;
    data['subjectCode'] = subjectCode;
    data['colorCode'] = colorCode;
    return data;
  }
}