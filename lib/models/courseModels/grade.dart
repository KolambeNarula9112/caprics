class CourseGradeId {
  late final String id;
  late final String name;
  String? colorCode;

  CourseGradeId({required this.id, required this.name});

  CourseGradeId.fromJson(Map<String, dynamic> json) {
    // debugPrint('enter 3.1');
    id = json['_id'] ?? 'id';
    name = json['name'] ?? 'name';
    colorCode = json['colorCode'];
    // debugPrint('exit 3.1');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['colorCode'] = colorCode;
    return data;
  }
}