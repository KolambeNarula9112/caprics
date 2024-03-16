class CoursePlannerModel {
  String? id;
  String? courseId;
  SubjectId? subjectId;
  int? priorityOrder;
  List<Descriptions>? descriptions;

  CoursePlannerModel({
    this.id,
    this.courseId,
    this.subjectId,
    this.priorityOrder,
    this.descriptions
  });

  CoursePlannerModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    courseId = json['courseId'];
    subjectId = json['subjectId'] != null
        ? SubjectId.fromJson(json['subjectId'])
        : null;
    priorityOrder = json['priorityOrder'];
    if (json['descriptions'] != null) {
      descriptions = <Descriptions>[];
      json['descriptions'].forEach((v) {
        descriptions!.add(Descriptions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['courseId'] = courseId;
    if (subjectId != null) {
      data['subjectId'] = subjectId!.toJson();
    }
    data['priorityOrder'] = priorityOrder;
    if (descriptions != null) {
      data['descriptions'] = descriptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubjectId {
  String? id;
  String? name;
  String? subjectCode;
  String? colorCode;
  String? status;
  String? courseCategoryId;
  String? createdAt;
  String? createdBy;
  int? v;
  String? icon;

  SubjectId({
    this.id,
    this.name,
    this.subjectCode,
    this.colorCode,
    this.status,
    this.courseCategoryId,
    this.createdAt,
    this.createdBy,
    this.v,
    this.icon
  });

  SubjectId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    subjectCode = json['subjectCode'];
    colorCode = json['colorCode'];
    status = json['status'];
    courseCategoryId = json['courseCategoryId'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    v = json['__v'];
    icon = json['icon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['subjectCode'] = subjectCode;
    data['colorCode'] = colorCode;
    data['status'] = status;
    data['courseCategoryId'] = courseCategoryId;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = v;
    data['icon'] = icon;
    return data;
  }
}

class Descriptions {
  String? text;
  String? id;

  Descriptions({this.text, this.id});

  Descriptions.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['text'] = text;
    data['_id'] = id;
    return data;
  }
}
