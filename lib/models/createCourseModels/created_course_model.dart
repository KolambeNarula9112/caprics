import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:caprics/models/courseModels/course_knowledge_gained.dart';
import 'package:caprics/models/courseModels/grade.dart';
import 'package:caprics/models/courseModels/subject.dart';
import 'package:flutter/material.dart';

class CreatedCourseModel {
  String? id;
  String? boardId;
  CourseGradeId? gradeId;
  CourseSubjectId? subjectId;
  CourseCategoryModel? courseCategoryId;
  String? versionId;
  String? name;
  String? originalName;
  String? fileName;
  String? filePath;
  String? status;
  String? modeOfDelivery;
  List<String>? accessibility;
  String? language;
  String? level;
  String? durationUnit;
  int? durationValue;
  List<CourseKnowledgeGained>? knowledgeGained;
  String? outcome;
  String? createdAt;
  String? createdBy;
  int? v;

  CreatedCourseModel({
    this.boardId,
    this.gradeId,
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
    this.id,
    this.v
  });

  CreatedCourseModel.fromJson(Map<String, dynamic> json) {
    boardId = json['boardId'];
    gradeId =  CourseGradeId.fromJson(json['classId']);//json['classId']['_id'];
    subjectId = CourseSubjectId.fromJson(json['subjectId']);
    courseCategoryId = CourseCategoryModel.fromJson(json['courseCategoryId']);
    versionId = json['versionId']['_id'];
    name = json['name'];
    originalName = json['originalName'];
    fileName = json['fileName'];
    filePath = json['filePath'];
    status = json['status'];
    modeOfDelivery = json['modeOfDelivery'];
    if(json['accessibility'] != null) {
      accessibility = List<String>.from(json['accessibility'].map((e) => e)).toList();
    } else {
      accessibility = [];
    }
    language = json['language'];
    level = json['level'];
    durationUnit = json['durationUnit'];
    durationValue = json['durationValue'];
    if (json['knowledgeGained'] != null) {
      knowledgeGained = <CourseKnowledgeGained>[];
      json['knowledgeGained'].forEach((v) {
        knowledgeGained!.add(CourseKnowledgeGained.fromJson(v));
      });
    }
    outcome = json['outcome'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    id = json['_id'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['boardId'] = boardId;
    data['classId'] = gradeId?.toJson();
    data['subjectId'] = subjectId?.toJson();
    data['courseCategoryId'] = courseCategoryId?.toJson();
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
    data['_id'] = id;
    data['__v'] = v;
    return data;
  }
}
