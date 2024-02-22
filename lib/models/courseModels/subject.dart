class CourseSubjectId {
  late final String id;
  late final String name;
  late final String subjectCode;
  late final String colorCode;

  CourseSubjectId({
    required this.id,
    required this.name,
    required this.subjectCode,
    required this.colorCode
  });

  CourseSubjectId.fromJson(Map<String, dynamic> json) {
    // debugPrint('enter 3.2');
    id = json['_id'] ?? 'id';
    name = json['name'] ?? 'name';
    subjectCode = json['subjectCode'] ?? 'subjectCode';
    colorCode = json['colorCode'] ?? 'colorCode';
    // debugPrint('exit 3.2');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['subjectCode'] = subjectCode;
    data['colorCode'] = colorCode;
    return data;
  }
}
