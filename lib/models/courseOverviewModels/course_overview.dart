import 'package:caprics/models/courseOverviewModels/subtopic_level_model.dart';
import 'package:caprics/models/courseOverviewModels/topic_level_model.dart';
import 'package:flutter/material.dart';

class CourseOverviewModel {
  String? id;
  CourseIdModel? courseId;
  List<Categories>? courseLevelCategories;
  List<TopicLevelModel>? topicLevel;
  List<SubtopicLevelModel>? subtopicLevel;

  CourseOverviewModel(
      {this.id,
      this.courseId,
      this.courseLevelCategories,
      this.topicLevel,
      this.subtopicLevel});

  CourseOverviewModel.fromJson(Map<String, dynamic> json) {
    debugPrint('enter 1');
    id = json['_id'];
    courseId = json['courseId'] != null
        ? CourseIdModel.fromJson(json['courseId'])
        : null;
    debugPrint('enter 2');
    if (json['courseLevel'] != null) {
      courseLevelCategories = [];
      json['courseLevel'].forEach((course) {
        courseLevelCategories!.add(Categories.fromJson(course));
      });
    }
    debugPrint('enter 3');
    if (json['topicLevel'] != null) {
      topicLevel = [];
      json['topicLevel'].forEach((topic) {
        topicLevel!.add(TopicLevelModel.fromJson(topic));
      });
    }
    debugPrint('enter 4');
    if (json['subTopicLevel'] != null) {
      subtopicLevel = [];
      json['subTopicLevel'].forEach((subtopic) {
        subtopicLevel!.add(SubtopicLevelModel.fromJson(subtopic));
      });
    }
    debugPrint('enter 5');
  }
}

class CourseIdModel {
  String? id;
  String? name;

  CourseIdModel({this.id, this.name});

  CourseIdModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    return data;
  }
}
