import 'package:caprics/models/categoryModels/course_knowledge_gained.dart';
import 'package:flutter/material.dart';

class CourseOverviewModel {

  late final String id;
  late final String boardId;
  late final String gradeId;
  late final String subjectId;
  late final String versionId;
  late final int positionIndex;
  late final int periodsCount;
  late final List<Overview> overview;
  late final String createdAt;
  late final String createdBy;
  late final int V;

  CourseOverviewModel({
    required this.id,
    required this.boardId,
    required this.gradeId,
    required this.subjectId,
    required this.versionId,
    required this.positionIndex,
    required this.periodsCount,
    required this.overview,
    required this.createdAt,
    required this.createdBy,
    required this.V,
  });

  CourseOverviewModel.fromJson(Map<String, dynamic> json){
    // debugPrint('enter 1');
    id = json['_id'];
    boardId = json['boardId'];
    gradeId = json['classId'];
    subjectId = json['subjectId'];
    versionId = json['versionId'];
    positionIndex = json['positionIndex'];
    periodsCount = json['periodsCount'];
    overview = List.from(json['overview']).map((e)=>Overview.fromJson(e)).toList();
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    V = json['__v'];
    // debugPrint('exit 1');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['boardId'] = boardId;
    data['classId'] = gradeId;
    data['subjectId'] = subjectId;
    data['versionId'] = versionId;
    data['positionIndex'] = positionIndex;
    data['periodsCount'] = periodsCount;
    data['overview'] = overview.map((e)=>e.toJson()).toList();
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = V;
    return data;
  }
}

class Overview {
  Overview({
    required this.categoryId,
    required this.courses,
    required this.topics,
    required this.subTopics,
    required this.id,
  });
  late final String categoryId;
  late final List<Courses> courses;
  late final List<TopicModel> topics;
  late final List<SubtopicModel> subTopics;
  late final String id;

  Overview.fromJson(Map<String, dynamic> json){
    // debugPrint('enter 2');
    categoryId = json['categoryId'];
    courses = List.from(json['courses']).map((e)=>Courses.fromJson(e)).toList();
    topics = List.from(json['topics']).map((e) => TopicModel.fromJson(e)).toList();
    subTopics = List.from(json['subTopics']).map((e) => SubtopicModel.fromJson(e)).toList();
    id = json['_id'];
    // debugPrint('exit 2');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['categoryId'] = categoryId;
    data['courses'] = courses.map((e)=>e.toJson()).toList();
    data['topics'] = topics;
    data['subTopics'] = subTopics;
    data['_id'] = id;
    return data;
  }
}

class Courses {
  Courses({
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
  late final String gradeId;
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

  Courses.fromJson(Map<String, dynamic> json){
    // debugPrint('enter 3');
    id = json['_id'];
    boardId = json['boardId'];
    gradeId = json['classId'];
    subjectId = json['subjectId'];
    courseCategoryId = json['courseCategoryId'];
    versionId = json['versionId'];
    name = json['name'];
    originalName = json['originalName'] ?? 'originalName';
    fileName = json['fileName'] ?? 'fileName';
    filePath = json['filePath'] ?? 'filePath';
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
    // debugPrint('exit 3');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['boardId'] = boardId;
    data['classId'] = gradeId;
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

class TopicModel {
  TopicModel({
    required this.id,
    required this.courseId,
    required this.topicName,
    required this.learningObjective,
    required this.skills,
    required this.methodologies,
    required this.createdAt,
    required this.createdBy,
    required this.V,
  });
  late final String id;
  late final String courseId;
  late final String topicName;
  late final String learningObjective;
  late final List<String> skills;
  late final List<String> methodologies;
  late final String createdAt;
  late final String createdBy;
  late final int V;

  TopicModel.fromJson(Map<String, dynamic> json){
    // debugPrint('enter 4');
    id = json['_id'];
    courseId = json['courseId'];
    topicName = json['topicName'];
    learningObjective = json['learningObjective'];
    skills = List.castFrom<dynamic, String>(json['skills']);
    methodologies = List.castFrom<dynamic, String>(json['methodologies']);
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    V = json['__v'];
    // debugPrint('exit 4');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['courseId'] = courseId;
    data['topicName'] = topicName;
    data['learningObjective'] = learningObjective;
    data['skills'] = skills;
    data['methodologies'] = methodologies;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = V;
    return data;
  }
}

class SubtopicModel {
  SubtopicModel({
    required this.id,
    required this.topicId,
    required this.name,
    required this.createdAt,
    required this.createdBy,
    required this.V,
  });
  late final String id;
  late final String topicId;
  late final String name;
  late final String createdAt;
  late final String createdBy;
  late final int V;

  SubtopicModel.fromJson(Map<String, dynamic> json){
    // debugPrint('enter 5');
    id = json['_id'];
    topicId = json['topicId'];
    name = json['name'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    V = json['__v'];
    // debugPrint('exit 5');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['topicId'] = topicId;
    data['name'] = name;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = V;
    return data;
  }
}
