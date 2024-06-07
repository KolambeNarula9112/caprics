import 'package:caprics/models/courseModels/methodologies.dart';
import 'package:caprics/models/courseModels/skills.dart';

class CoursePlannerByCourseIdModel {
  String? id;
  List<Details>? details;

  CoursePlannerByCourseIdModel({this.id, this.details});

  CoursePlannerByCourseIdModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(Details.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    if (details != null) {
      data['details'] = details!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Details {
  String? name, description;
  int? dayOrder;
  String? day;
  Topic? topic;
  String? id;
  List<SkillsModel> skills = [];
  List<MethodologyModel> methodologies = [];

  Details(
      {this.name,
      this.description,
      this.dayOrder,
      this.day,
      this.topic,
      this.id});

  Details.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    description = json['description'];
    dayOrder = json['dayOrder'];
    day = json['day'];
    topic = json['topic'] != null ? Topic.fromJson(json['topic']) : null;
    if (json['skills'] != null) {
      skills = List.from(json['skills'])
          .map((e) => SkillsModel.fromJson(e))
          .toList();
    }
    if (json['methodologies'] != null) {
      methodologies = List.from(json['methodologies'])
          .map((e) => MethodologyModel.fromJson(e))
          .toList();
    }
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['description'] = description;
    data['dayOrder'] = dayOrder;
    data['day'] = day;
    if (topic != null) {
      data['topic'] = topic!.toJson();
    }
    if (skills.isNotEmpty) {
      data['skills'] = skills.map((e) => e.toJson()).toList();
    }
    if (methodologies.isNotEmpty) {
      data['methodologies'] = methodologies.map((e) => e.toJson()).toList();
    }
    data['_id'] = id;
    return data;
  }
}

class Topic {
  String? id;
  String? courseId;
  String? topicName;
  String? learningObjective;
  List<SkillsModel>? skills;
  List<MethodologyModel>? methodologies;
  String? createdAt;
  String? createdBy;
  int? iV;
  late int topicOrder;
  String? updatedAt;
  String? updatedBy;
  late final int duration;

  Topic(
      {this.id,
      this.courseId,
      this.topicName,
      this.learningObjective,
      this.skills,
      this.methodologies,
      this.createdAt,
      this.createdBy,
      this.iV,
      required this.topicOrder,
      this.updatedAt,
      this.updatedBy,
      required this.duration});

  Topic.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    courseId = json['courseId'];
    topicName = json['topicName'];
    learningObjective = json['learningObjective'];
    if (json['skills'] != null) {
      skills = <SkillsModel>[];
      json['skills'].forEach((v) {
        skills!.add(SkillsModel.fromJson(v));
      });
    }
    if (json['methodologies'] != null) {
      methodologies = <MethodologyModel>[];
      json['methodologies'].forEach((v) {
        methodologies!.add(MethodologyModel.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    iV = json['__v'];
    topicOrder = json['topicOrder'] ?? double.maxFinite.toInt();
    updatedAt = json['updatedAt'];
    updatedBy = json['updatedBy'];
    duration = json['duration'] ?? -1;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['courseId'] = courseId;
    data['topicName'] = topicName;
    data['learningObjective'] = learningObjective;
    if (skills != null) {
      data['skills'] = skills!.map((v) => v.toJson()).toList();
    }
    if (methodologies != null) {
      data['methodologies'] = methodologies!.map((v) => v.toJson()).toList();
    }
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = iV;
    if(topicOrder != double.maxFinite.toInt()) {
      data['topicOrder'] = topicOrder;
    }
    data['updatedAt'] = updatedAt;
    data['updatedBy'] = updatedBy;
    data['duration'] = duration;
    return data;
  }
}
