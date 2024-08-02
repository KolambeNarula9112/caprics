import 'package:caprics/models/courseProgress/course_progress_model2.dart';
import 'package:flutter/services.dart';

import '../viewPlannerModels/course_planner.dart';

class PPCourseProgress{
  final String id;
  final PPCourse? course;
  final List<PPCourseProgressDescription> description;
  final int totalDescriptions;
  final int completedDescriptions;
  final int progress;

  PPCourseProgress({
    required this.id,
    required this.course,
    required this.description,
    required this.totalDescriptions,
    required this.completedDescriptions,
    required this.progress,
  });

  factory PPCourseProgress.fromJSON(Map<String,dynamic> json){
    return PPCourseProgress(
        id : json.containsKey('id')
            ? json['id'] ?? 'NA'
            : 'NA',
        course : json.containsKey('course')
            ? PPCourse.fromJSON(json['course'])
            : null,
        description : json.containsKey('description')
            ? json['description'].map((e) => PPCourseProgressDescription.fromJSON(e)).toList().cast<PPCourseProgressDescription>()
            : null,
        totalDescriptions : json.containsKey('totalDescriptions')
            ? json['totalDescriptions'] ?? 0
            : 0,
        completedDescriptions : json.containsKey('completedDescriptions')
            ? json['completedDescriptions'] ?? 0
            : 0,
        progress : json.containsKey('progress')
            ? json['progress'] ?? 0
            : 0,

    );
  }
}

class PPCourse{
  final String id;
  final String boardId;
  final String classId;
  final String subjectId;
  final String courseCategoryId;
  final String versionId;
  final String name;
  final String status;
  final String modeOfDelivery;
  final String language;
  final String level;
  final String durationUnit;
  final String outcome;
  final String createdBy;
  final String updatedBy;
  final String fileName;
  final String filePath;
  final String originalName;
  final String isPrePrimary;
  final int durationValue;
  final DateTime updatedAt;
  final List<String> accessibility;
  final List<KnowledgeGained2> knowledgeGained;

  PPCourse({
    required this.id,
    required this.boardId,
    required this.classId,
    required this.subjectId,
    required this.courseCategoryId,
    required this.versionId,
    required this.name,
    required this.status,
    required this.modeOfDelivery,
    required this.language,
    required this.level,
    required this.durationUnit,
    required this.outcome,
    required this.createdBy,
    required this.updatedBy,
    required this.fileName,
    required this.filePath,
    required this.originalName,
    required this.isPrePrimary,
    required this.durationValue,
    required this.updatedAt,
    required this.accessibility,
    required this.knowledgeGained,
  });

  factory PPCourse.fromJSON(Map<String,dynamic> json){
    return PPCourse(
      id : json.containsKey('_id') ? json['_id'] ?? 'NA' : 'NA',
      boardId : json.containsKey('boardId') ? json['boardId'] ?? 'NA' : 'NA',
      classId : json.containsKey('classId') ? json['classId'] ?? 'NA' : 'NA',
      subjectId : json.containsKey('subjectId') ? json['subjectId'] ?? 'NA' : 'NA',
      courseCategoryId : json.containsKey('courseCategoryId') ? json['courseCategoryId'] ?? 'NA' : 'NA',
      versionId : json.containsKey('versionId') ? json['versionId'] ?? 'NA' : 'NA',
      name : json.containsKey('name') ? json['name'] ?? 'NA' : 'NA',
      status : json.containsKey('status') ? json['status'] ?? 'NA' : 'NA',
      modeOfDelivery : json.containsKey('modeOfDelivery') ? json['modeOfDelivery'] ?? 'NA' : 'NA',
      language : json.containsKey('language') ? json['language'] ?? 'NA' : 'NA',
      level : json.containsKey('level') ? json['level'] ?? 'NA' : 'NA',
      durationUnit : json.containsKey('durationUnit') ? json['durationUnit'] ?? 'NA' : 'NA',
      outcome : json.containsKey('outcome') ? json['outcome'] ?? 'NA' : 'NA',
      createdBy : json.containsKey('createdBy') ? json['createdBy'] ?? 'NA' : 'NA',
      updatedBy : json.containsKey('updatedBy') ? json['updatedBy'] ?? 'NA' : 'NA',
      fileName : json.containsKey('fileName') ? json['fileName'] ?? 'NA' : 'NA',
      filePath : json.containsKey('filePath') ? json['filePath'] ?? 'NA' : 'NA',
      originalName : json.containsKey('originalName') ? json['originalName'] ?? 'NA' : 'NA',
      isPrePrimary : json.containsKey('isPrePrimary') ? json['isPrePrimary'] ?? true : false,
      durationValue : json.containsKey('durationValue') ? int.tryParse(json['durationValue'].toString())??0 : 0,
      updatedAt : json.containsKey('updatedAt')
          ? DateTime.tryParse(json['updatedAt'])?? DateTime(2024)
          : DateTime(2024),
      accessibility : json.containsKey('accessibility') ? json['accessibility'].cast<String>() ?? <String>[] : <String>[],
      knowledgeGained : json.containsKey('knowledgeGained')
          ? json['knowledgeGained'].map((e) => KnowledgeGained2.fromJSON(e)).toList().cast<KnowledgeGained2>()
          : <KnowledgeGained2>[],
    );
  }
}

class PPCourseProgressDescription{
  final String id;
  final String text;
  final int weightage;
  final List<PPCourseProgressDescProgress> progress;

  PPCourseProgressDescription({
    required this.id,
    required this.text,
    required this.weightage,
    required this.progress,
  });

  factory PPCourseProgressDescription.fromJSON(Map<String, dynamic> json){
    return PPCourseProgressDescription(
      id: json.containsKey('_id') ? json['_id'] ?? 'NA' : 'NA',
      text: json.containsKey('text') ? json['text'] ?? 'NA' : 'NA',
      weightage: json.containsKey('weightage') ? int.tryParse(json['weightage'].toString()) ?? 0 : 0,
      progress: json.containsKey('progress')
          ? json['progress'].map((e) => PPCourseProgressDescProgress.fromJSON(e))
          : <PPCourseProgressDescProgress>[],
    );
  }
}

class PPCourseProgressDescProgress{
  final String id;
  final String coursePlannerId;
  final String descriptionId;
  final String sectionId;
  // final String addedBy;
  // final String updatedBy;
  // final DateTime createdAt;
  // final DateTime updatedAt;

  PPCourseProgressDescProgress({
    required this.id,
    required this.coursePlannerId,
    required this.descriptionId,
    required this.sectionId,
  });

  factory PPCourseProgressDescProgress.fromJSON(Map<String,dynamic> json){
    return PPCourseProgressDescProgress(
      id: json.containsKey('_id') ? json['_id'] ?? 'NA' : 'NA',
      coursePlannerId: json.containsKey('coursePlannerId') ? json['coursePlannerId'] ?? 'NA' : 'NA' ,
      descriptionId: json.containsKey('descriptionId') ? json['descriptionId'] ?? 'NA' : 'NA' ,
      sectionId: json.containsKey('sectionId') ? json['sectionId'] ?? 'NA' : 'NA' ,
    );
  }

}
