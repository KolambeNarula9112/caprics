import 'dart:convert';

import 'package:caprics/models/courseModels/methodologies.dart';
import 'package:caprics/models/courseModels/skills.dart';

import 'courseModels/course_knowledge_gained.dart';

class CourseDetailsModel {
  CourseDetailsModel({
    required this.boardId,
    required this.classId,
    required this.id,
  });
  late final String boardId;
  late final String classId;
  late final String subjectId;
  late final String courseCategoryId;
  late final String versionId;
  late final String name;
  late final String fileName;
  late final String modeOfDelivery;
  late final List<String> accessibility;
  late final String language;
  late final String level;
  late final String durationUnit;
  late final int durationValue;
  late final List<CourseKnowledgeGained> knowledgeGained;
  late final String outcome;
  late final List<TopicModel> topics;
  late final String id;

  CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    boardId = json['boardId'] ?? 'boardId';
    classId = json['classId'] ?? 'classId';
    subjectId = json['subjectId'] ?? 'subjectId';
    courseCategoryId = json['courseCategoryId'] ?? 'courseCategoryId';
    versionId = json['versionId'] ?? 'versionId';
    name = json['name'] ?? 'name';
    fileName = json['fileName'] ?? "";
    modeOfDelivery = json['modeOfDelivery'] ?? 'modeOfDelivery';
    if(json['accessibility'] != null) {
      accessibility = List<String>.from(json['accessibility'].map((e) => e)).toList();
    } else {
      accessibility = [];
    }
    language = json['language'] ?? 'language';
    level = json['level'] ?? 'LEVEL';
    durationUnit = json['durationUnit'] ?? 'durationUnit';
    durationValue = json['durationValue'] ?? -1;
    knowledgeGained = json['knowledgeGained'] != null ? List.from(json['knowledgeGained'])
        .map((e) => CourseKnowledgeGained.fromJson(e))
        .toList(): <CourseKnowledgeGained>[];
    outcome = json['outcome'] ?? 'outcome';
    topics =
        List.from(json['topics']).map((e) => TopicModel.fromJson(e)).toList();
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['boardId'] = boardId;
    data['classId'] = classId;
    data['_id'] = id;
    data['subjectId'] = subjectId;
    data['courseCategoryId'] = courseCategoryId;
    data['name'] = name;
    data['fileName'] = fileName;
    if(knowledgeGained.isNotEmpty) {
      data['knowledgeGained'] = knowledgeGained.map((e) => e.toJson()).toList();
    }
    data['durationUnit'] = durationUnit;
    data['durationValue'] = durationValue;
    data['language'] = language;
    data['level'] = level;
    data['modeOfDelivery'] = modeOfDelivery;
    data['outcome'] = outcome;
    if(topics.isNotEmpty) {
      data['topics'] = topics.map((e) => e.toJson()).toList();
    }


    return data;
  }
}

class TopicModel {
  TopicModel({
    required this.topicName,
    required this.learningObjective,
    required this.skills,
    required this.methodologies,
    required this.id,
    required this.duration,
    required this.topicOrder
  });
  String? topicName;
  String? learningObjective;
  List<SkillsModel> skills = [];
  List<MethodologyModel> methodologies = [];
  List<SubTopicModel> subTopics = [];
  String? id;
  late final int duration, topicOrder;

  TopicModel.fromJson(Map<String, dynamic> json) {
    topicName = json['topicName'];
    learningObjective = json['learningObjective'];
    if(json['skills'] != null) {
      skills = List.from(json['skills']).map((e) => SkillsModel.fromJson(e)).toList();
    }
    if(json['methodologies'] != null) {
      methodologies = List.from(json['methodologies'])
          .map((e) => MethodologyModel.fromJson(e))
          .toList();
    }
    if(json['subTopics'] != null) {
      subTopics = List.from(json['subTopics']).map((e) => SubTopicModel.fromJson(e)).toList();
    }

    id = json['_id'];
    topicOrder = json['topicOrder'] ?? double.maxFinite.toInt();
    duration = json['duration'] ?? -1;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['topicName'] = topicName;
    data['learningObjective'] = learningObjective;
    data['_id'] = id;
    data['duration'] = duration;
    if(skills.isNotEmpty) {
      data['skills'] = skills.map((e) => e.toJson()).toList();
    }
    if(methodologies.isNotEmpty) {
      data['methodologies'] = methodologies.map((e) => e.toJson()).toList();
    }
    if(topicOrder != double.maxFinite.toInt()) {
      data['topicOrder'] = topicOrder;
    }
    if(subTopics.isNotEmpty) {
      data['subTopics'] = subTopics.map((e) => e.toJson()).toList();
    }
    return data;
  }
}

class SubTopicModel {
  SubTopicModel({
    required this.name,
    required this.description,
    required this.id,
    required this.visibility,
  });
  late final String name;
  late final String description;
  late final bool visibility;
  List<TabModel> tabs = [];
  late final String id;

  SubTopicModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    description = json['description'] ?? "";
    visibility = json['visibility'] ?? true;
    if(json['tabs'] != null || json['tabs'].isNotEmpty) {
      tabs = List.from(json['tabs']).map((e) => TabModel.fromJson(e)).toList();
    }
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['_id'] = id;
    data['visibility'] = visibility;
    data['description'] = description;
    if(tabs.isNotEmpty) {
      data['tabs'] = tabs.map((e) => e.toJson()).toList();
    }
    return data;
  }
}

class TabModel {
  TabModel({
    required this.name,
    required this.id,
  });
  late final String name;
  late final String id;
  List<PageModel> page = [];

  TabModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    if(json['page'] != null || json['page'].isNotEmpty) {
      page = List.from(json['page']).map((e) => PageModel.fromJson(e)).toList();
      page.sort((a, b) => a.priorityOrder.compareTo(b.priorityOrder));
    }

    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['_id'] = id;
    if(page.isNotEmpty) {
      data['page'] = page.map((e) => e.toJson()).toList();
    }
    return data;
  }
}

class PageModel {
  PageModel({
    required this.type,
    required this.content,
    required this.contentId,
    required this.priorityOrder,
    required this.id,
  });
  late final String type;
  late final String content;
  late final String contentId;
  late final int priorityOrder;
  late final String id;

  PageModel.fromJson(Map<String, dynamic> json) {
    // print("PAGE : $json");
    type = json['type'];
    content = jsonEncode(json['content'] ?? {}) ;
    priorityOrder = json['priorityOrder'];
    contentId = json['contentId'] ?? "";
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['type'] = type;
    data['content'] = content;
    data['priorityOrder'] = priorityOrder;
    data['contentId'] = contentId;
    data['_id'] = id;
    return data;
  }
}
