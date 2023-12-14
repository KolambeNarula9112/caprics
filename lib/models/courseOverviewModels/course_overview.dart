import 'package:caprics/models/courseOverviewModels/course_level_model.dart';
import 'package:caprics/models/courseOverviewModels/subtopic_level_model.dart';
import 'package:caprics/models/courseOverviewModels/topic_level_model.dart';
import 'package:flutter/material.dart';

class CourseOverviewModel {
  String? id;
  CourseIdModel? courseId;
  List<Categories>? courseLevel;
  List<TopicLevelModel>? topicLevel;
  List<SubtopicLevelModel>? subtopicLevel;

  CourseOverviewModel(
      {this.id,
      this.courseId,
      this.courseLevel,
      this.topicLevel,
      this.subtopicLevel});

  CourseOverviewModel.fromJson(Map<String, dynamic> json) {
    // debugPrint('enter 1');
    id = json['_id'];
    courseId = json['courseId'] != null
        ? CourseIdModel.fromJson(json['courseId'])
        : null;
    if (json['courseLevel'] != null) {
      courseLevel = [];
      json['courseLevel'].forEach((course) {
        courseLevel!.add(Categories.fromJson(course));
      });
    }
    if (json['topicLevel'] != null) {
      topicLevel = [];
      json['topicLevel'].forEach((topic) {
        topicLevel!.add(TopicLevelModel.fromJson(topic));
      });
    }
    if (json['subTopicLevel'] != null) {
      subtopicLevel = [];
      json['subTopicLevel'].forEach((subtopic) {
        subtopicLevel!.add(SubtopicLevelModel.fromJson(subtopic));
      });
    }
  }
}

class CourseIdModel {
  String? sId;
  String? name;

  CourseIdModel({this.sId, this.name});

  CourseIdModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    return data;
  }
}
