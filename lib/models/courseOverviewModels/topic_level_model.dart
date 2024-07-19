import 'package:caprics/models/categoryModels/course_category.dart';
import 'package:flutter/material.dart';

class TopicLevelModel {
  TopicId? topicId;
  List<Categories>? categories;
  String? sId;

  TopicLevelModel({this.topicId, this.categories, this.sId});

  TopicLevelModel.fromJson(Map<String, dynamic> json) {
    topicId =
        json['topicId'] != null ? TopicId.fromJson(json['topicId']) : null;
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (topicId != null) {
      data['topicId'] = topicId!.toJson();
    }
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    data['_id'] = sId;
    return data;
  }
}

class TopicId {
  String? id;
  String? courseId;
  String? topicName;
  String? learningObjective;
  List<String>? skills;
  List<String>? methodologies;

  TopicId(
      {this.id,
      this.courseId,
      this.topicName,
      this.learningObjective,
      this.skills,
      this.methodologies});

  TopicId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    courseId = json['courseId'];
    topicName = json['topicName'];
    learningObjective = json['learningObjective'];
    skills = json['skills'].cast<String>();
    methodologies = json['methodologies'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['courseId'] = courseId;
    data['topicName'] = topicName;
    data['learningObjective'] = learningObjective;
    data['skills'] = skills;
    data['methodologies'] = methodologies;
    return data;
  }
}

class Categories {
  CourseCategoryModel? categoryId;
  List<Courses>? courses;
  String? id;

  Categories({this.categoryId, this.courses, this.id});

  Categories.fromJson(Map<String, dynamic> json) {
    debugPrint('enter 2.1');
    categoryId = json['categoryId'] != null
        ? CourseCategoryModel.fromJson(json['categoryId'])
        : null;
    debugPrint('enter 2.2');
    if (json['courses'] != null) {
      courses = <Courses>[];
      json['courses'].forEach((v) {
        courses!.add(Courses.fromJson(v));
      });
    }
    debugPrint('enter 2.2');
    id = json['_id'];
    debugPrint('enter 2.3');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (categoryId != null) {
      data['categoryId'] = categoryId!.toJson();
    }
    if (courses != null) {
      data['courses'] = courses!.map((v) => v.toJson()).toList();
    }
    data['_id'] = id;
    return data;
  }
}

// class CategoryId {
//   String? sId;
//   String? name;
//   String? status;
//   String? topicAliasSingular;
//   String? topicAliasPlural;
//   String? subTopicAliasSingular;
//   String? subTopicAliasPlural;
//   String? courseAliasSingular;
//   String? courseAliasPlural;
//   String? colorCode;
//   String? logo;
//   bool? isAssignedToStudents;
//
//   CategoryId(
//       {this.sId,
//       this.name,
//       this.status,
//       this.topicAliasSingular,
//       this.topicAliasPlural,
//       this.subTopicAliasSingular,
//       this.subTopicAliasPlural,
//       this.courseAliasSingular,
//       this.courseAliasPlural,
//       this.colorCode,
//       this.isAssignedToStudents,
//       this.logo});
//
//   CategoryId.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     status = json['status'];
//     topicAliasSingular = json['topicAliasSingular'];
//     topicAliasPlural = json['topicAliasPlural'];
//     subTopicAliasSingular = json['subTopicAliasSingular'];
//     subTopicAliasPlural = json['subTopicAliasPlural'];
//     courseAliasSingular = json['courseAliasSingular'];
//     courseAliasPlural = json['courseAliasPlural'];
//     colorCode = json['colorCode'];
//     logo = json['logo'];
//     isAssignedToStudents = json['isAssignedToStudents'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['name'] = name;
//     data['status'] = status;
//     data['topicAliasSingular'] = topicAliasSingular;
//     data['topicAliasPlural'] = topicAliasPlural;
//     data['subTopicAliasSingular'] = subTopicAliasSingular;
//     data['subTopicAliasPlural'] = subTopicAliasPlural;
//     data['courseAliasSingular'] = courseAliasSingular;
//     data['courseAliasPlural'] = courseAliasPlural;
//     data['colorCode'] = colorCode;
//     data['logo'] = logo;
//     data['isAssignedToStudents'] = isAssignedToStudents;
//     return data;
//   }
// }

class Courses {
  String? id;
  String? name;
  String? fileName;
  String? durationUnit;
  int? durationValue;

  Courses(
      {this.id,
      this.name,
      this.fileName,
      this.durationUnit,
      this.durationValue});

  Courses.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    fileName = json['fileName'];
    durationUnit = json['durationUnit'] ?? '';
    durationValue = json['durationValue'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['fileName'] = fileName;
    data['durationUnit'] = durationUnit;
    data['durationValue'] = durationValue;
    return data;
  }
}
