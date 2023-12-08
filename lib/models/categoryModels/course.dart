import 'package:caprics/models/categoryModels/course_knowledge_gained.dart';

class CourseModel {
  CourseModel({
    required this.id,
    required this.boardId,
    required this.classId,
    required this.subjectId,
    required this.courseCategoryId,
    required this.versionId,
    required this.name,
    required this.originalName,
    required this.fileName,
    required this.filePath,
    required this.status,
    required this.modeOfDelivery,
    required this.accessibility,
    required this.language,
    required this.level,
    required this.durationUnit,
    required this.durationValue,
    required this.knowledgeGained,
    required this.outcome,
    required this.createdAt,
    required this.createdBy,
    required this.V,
  });
  late final String id;
  late final String boardId;
  late final String classId;
  late final String subjectId;
  late final String courseCategoryId;
  late final String versionId;
  late final String name;
  late final String originalName;
  late final String fileName;
  late final String filePath;
  late final String status;
  late final String modeOfDelivery;
  late final String accessibility;
  late final String language;
  late final String level;
  late final String durationUnit;
  late final int durationValue;
  late final List<CourseKnowledgeGained> knowledgeGained;
  late final String outcome;
  late final String createdAt;
  late final String createdBy;
  late final int V;

  CourseModel.fromJson(Map<String, dynamic> json){
    id = json['_id'];
    boardId = json['boardId'];
    classId = json['classId'];
    subjectId = json['subjectId'];
    courseCategoryId = json['courseCategoryId'];
    versionId = json['versionId'];
    name = json['name'];
    originalName = json['originalName'] ?? 'Original Name';
    fileName = json['fileName'] ?? 'File Name';
    filePath = json['filePath'] ?? 'File Path';
    status = json['status'];
    modeOfDelivery = json['modeOfDelivery'];
    accessibility = json['accessibility'];
    language = json['language'];
    level = json['level'];
    durationUnit = json['durationUnit'];
    durationValue = json['durationValue'];
    knowledgeGained = List.from(json['knowledgeGained']).map((e)=>CourseKnowledgeGained.fromJson(e)).toList();
    outcome = json['outcome'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    V = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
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
    data['knowledgeGained'] = knowledgeGained.map((e)=>e.toJson()).toList();
    data['outcome'] = outcome;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = V;
    return data;
  }
}