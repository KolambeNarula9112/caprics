import 'package:caprics/models/categoryModels/course_knowledge_gained.dart';
import 'package:flutter/material.dart';

class CourseModel {
  CourseModel({
    required this.id,
    required this.boardId,
    required this.gradeId,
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
  late final GradeId gradeId;
  late final SubjectId subjectId;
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
    // debugPrint('enter 3');
    id = json['_id'] ?? 'id';
    boardId = json['boardId'] ?? 'boardId';
    gradeId = GradeId.fromJson(json['classId']);
    subjectId = SubjectId.fromJson(json['subjectId'] ?? {});
    courseCategoryId = json['courseCategoryId'] ?? 'courseCategoryId';
    versionId = json['versionId'] ?? 'versionId';
    name = json['name'] ?? 'name';
    originalName = json['originalName'] ?? 'Original Name';
    fileName = json['fileName'] ?? 'File Name';
    filePath = json['filePath'] ?? 'File Path';
    status = json['status'] ?? 'status';
    modeOfDelivery = json['modeOfDelivery'] ?? 'modeOfDelivery';
    accessibility = json['accessibility'] ?? 'accessibility';
    language = json['language'] ?? 'language';
    level = json['level'] ?? 'level';
    durationUnit = json['durationUnit'] ?? 'durationUnit';
    durationValue = json['durationValue'] ?? 'durationValue';
    knowledgeGained = List.from(json['knowledgeGained'])
        .map((e) => CourseKnowledgeGained.fromJson(e))
        .toList();
    outcome = json['outcome'] ?? 'outcome';
    createdAt = json['createdAt'] ?? 'createdAt';
    createdBy = json['createdBy'] ?? 'createdBy';
    V = json['__v'] ?? 'V';
    // debugPrint('exit 3');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['boardId'] = boardId;
    data['classId'] = gradeId.toJson();
    data['subjectId'] = subjectId.toJson();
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
    data['knowledgeGained'] = knowledgeGained.map((e) => e.toJson()).toList();
    data['outcome'] = outcome;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = V;
    return data;
  }
}

class GradeId {
  late final String id;
  late final String name;

  GradeId({required this.id, required this.name});

  GradeId.fromJson(Map<String, dynamic> json) {
    // debugPrint('enter 3.1');
    id = json['_id'] ?? 'id';
    name = json['name'] ?? 'name';
    // debugPrint('exit 3.1');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    return data;
  }
}

class SubjectId {
  late final String id;
  late final String name;
  late final String subjectCode;
  late final String colorCode;

  SubjectId({
    required this.id,
    required this.name,
    required this.subjectCode,
    required this.colorCode
  });

  SubjectId.fromJson(Map<String, dynamic> json) {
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
    return data;
  }
}
