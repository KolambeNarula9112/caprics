import 'package:caprics/models/categoryModels/course_category.dart';

class CreatedCourseModel {
  String? boardId;
  String? classId;
  SubjectModel? subjectId;
  CourseCategoryModel? courseCategoryId;
  String? versionId;
  String? name;
  String? originalName;
  String? fileName;
  String? filePath;
  String? status;
  String? modeOfDelivery;
  String? accessibility;
  String? language;
  String? level;
  String? durationUnit;
  int? durationValue;
  List<KnowledgeGained>? knowledgeGained;
  String? outcome;
  String? createdAt;
  String? createdBy;
  String? updatedBy;
  String? id;
  int? v;

  CreatedCourseModel({
    this.boardId,
    this.classId,
    this.subjectId,
    this.courseCategoryId,
    this.versionId,
    this.name,
    this.originalName,
    this.fileName,
    this.filePath,
    this.status,
    this.modeOfDelivery,
    this.accessibility,
    this.language,
    this.level,
    this.durationUnit,
    this.durationValue,
    this.knowledgeGained,
    this.outcome,
    this.createdAt,
    this.createdBy,
    this.updatedBy,
    this.id,
    this.v
  });

  CreatedCourseModel.fromJson(Map<String, dynamic> json) {
    boardId = json['boardId'];
    classId = json['classId']['_id'];
    subjectId = SubjectModel.fromJson(json['subjectId']);
    courseCategoryId = CourseCategoryModel.fromJson(json['courseCategoryId']);
    versionId = json['versionId']['_id'];
    name = json['name'];
    originalName = json['originalName'];
    fileName = json['fileName'];
    filePath = json['filePath'];
    status = json['status'];
    modeOfDelivery = json['modeOfDelivery'];
    accessibility = json['accessibility'];
    language = json['language'];
    level = json['level'];
    durationUnit = json['durationUnit'];
    durationValue = json['durationValue'];
    if (json['knowledgeGained'] != null) {
      knowledgeGained = <KnowledgeGained>[];
      json['knowledgeGained'].forEach((v) {
        knowledgeGained!.add(KnowledgeGained.fromJson(v));
      });
    }
    outcome = json['outcome'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    id = json['_id'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['boardId'] = boardId;
    data['classId'] = classId;
    data['subjectId'] = subjectId;
    data['courseCategoryId'] = courseCategoryId;
    data['versionId'] = versionId;
    data['name'] = name;
    data['originalName'] = originalName;
    data['fileName'] = fileName;
    data['filePath'] = filePath;
    data['status'] = status;
    data['modeOfDelivery'] = modeOfDelivery;
    data['accessibility'] = accessibility;
    data['language'] = language;
    data['level'] = level;
    data['durationUnit'] = durationUnit;
    data['durationValue'] = durationValue;
    if (knowledgeGained != null) {
      data['knowledgeGained'] =
          knowledgeGained!.map((v) => v.toJson()).toList();
    }
    data['outcome'] = outcome;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['updatedBy'] = updatedBy;
    data['_id'] = id;
    data['__v'] = v;
    return data;
  }
}

class SubjectModel {
  String? id;
  String? classId;
  String? name;
  String? subjectCode;
  String? colorCode;
  String? status;
  String? createdAt;
  String? createdByName;
  String? createdBy;
  int? v;
  String? courseCategoryId;

  SubjectModel(
      {String? sId,
        this.classId,
        this.name,
        this.subjectCode,
        this.colorCode,
        this.status,
        this.createdAt,
        this.createdByName,
        this.createdBy,
        this.v,
        this.courseCategoryId}) : id = sId;

  SubjectModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    classId = json['classId'];
    name = json['name'];
    subjectCode = json['subjectCode'];
    colorCode = json['colorCode'];
    status = json['status'];
    createdAt = json['createdAt'];
    createdByName = json['createdByName'];
    createdBy = json['createdBy'];
    v = json['__v'];
    courseCategoryId = json['courseCategoryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['classId'] = classId;
    data['name'] = name;
    data['subjectCode'] = subjectCode;
    data['colorCode'] = colorCode;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['createdByName'] = createdByName;
    data['createdBy'] = createdBy;
    data['__v'] = v;
    data['courseCategoryId'] = courseCategoryId;
    return data;
  }
}


class KnowledgeGained {
  String? name;
  int? points;
  String? id;

  KnowledgeGained({this.name, this.points, this.id});

  KnowledgeGained.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    points = json['points'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['points'] = points;
    data['id'] = id;
    return data;
  }
}
