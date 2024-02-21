import 'package:flutter/material.dart';

class CourseCategoryModel {
  CourseCategoryModel({
    required this.id,
    required this.name,
    required this.status,
    required this.topicAliasSingular,
    required this.topicAliasPlural,
    required this.subTopicAliasSingular,
    required this.subTopicAliasPlural,
    // required this.createdBy,
    // required this.createdAt,
    // required this.updatedAt,
    // required this.V,
    required this.colorCode,
    required this.courseAliasPlural,
    required this.courseAliasSingular,
    required this.logo,
    required this.isAssignedToStudents,
  });
  late final String id;
  late final String name;
  late final String status;
  late final String topicAliasSingular;
  late final String topicAliasPlural;
  late final String subTopicAliasSingular;
  late final String subTopicAliasPlural;
  // late final String createdBy;
  // late final String createdAt;
  // late final String updatedAt;
  // late final int V;
  late final String colorCode;
  late final String courseAliasPlural;
  late final String courseAliasSingular;
  late final String logo;
  late final bool isAssignedToStudents;

  CourseCategoryModel.fromJson(Map<String, dynamic> json) {
    // debugPrint('enter 4');
    id = json['_id'] ?? 'id';
    name = json['name'] ?? 'name';
    status = json['status'] ?? 'status';
    topicAliasSingular = json['topicAliasSingular'] ?? 'topicAliasSingular';
    topicAliasPlural = json['topicAliasPlural'] ?? 'topicAliasPlural';
    subTopicAliasSingular = json['subTopicAliasSingular'] ?? 'subTopicAliasSingular';
    subTopicAliasPlural = json['subTopicAliasPlural'] ?? 'subTopicAliasPlural';
    // createdBy = json['createdBy'] ?? 'createdBy';
    // createdAt = json['createdAt'] ?? 'createdAt';
    // updatedAt = json['updatedAt'] ?? 'updatedAt';
    // V = json['__v'] ?? -1;
    colorCode = json['colorCode'] ?? '#FFFFFF';
    courseAliasPlural = json['courseAliasPlural'] ?? 'Courses';
    courseAliasSingular = json['courseAliasSingular'] ?? 'Course';
    logo = json['logo'] ?? 'logo';
    isAssignedToStudents = json['isAssignedToStudents'] ?? false;
    // debugPrint('exit 4');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['status'] = status;
    data['topicAliasSingular'] = topicAliasSingular;
    data['topicAliasPlural'] = topicAliasPlural;
    data['subTopicAliasSingular'] = subTopicAliasSingular;
    data['subTopicAliasPlural'] = subTopicAliasPlural;
    // data['createdBy'] = createdBy;
    // data['createdAt'] = createdAt;
    // data['updatedAt'] = updatedAt;
    // data['__v'] = V;
    data['colorCode'] = colorCode;
    data['courseAliasPlural'] = courseAliasPlural;
    data['courseAliasSingular'] = courseAliasSingular;
    data['logo'] = logo;
    data['isAssignedToStudents'] = isAssignedToStudents;
    return data;
  }
}
