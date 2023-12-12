import 'dart:convert';

import 'categoryModels/course_knowledge_gained.dart';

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
  late final String accessibility;
  late final String language;
  late final String level;
  late final String durationUnit;
  late final int durationValue;
  late final List<CourseKnowledgeGained> knowledgeGained;
  late final String outcome;
  late final List<TopicModel> topics;
  late final String id;

  CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    boardId = json['boardId'];
    classId = json['classId'];
    subjectId = json['subjectId'];
    courseCategoryId = json['courseCategoryId'];
    versionId = json['versionId'];
    name = json['name'];
    fileName = json['fileName'] ?? "";
    modeOfDelivery = json['modeOfDelivery'];
    accessibility = json['accessibility'];
    language = json['language'];
    level = json['level'];
    durationUnit = json['durationUnit'];
    durationValue = json['durationValue'];
    knowledgeGained = List.from(json['knowledgeGained'])
        .map((e) => CourseKnowledgeGained.fromJson(e))
        .toList();
    outcome = json['outcome'];
    topics =
        List.from(json['topics']).map((e) => TopicModel.fromJson(e)).toList();
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['boardId'] = boardId;
    data['classId'] = classId;
    data['_id'] = id;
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
  });
  late final String topicName;
  late final String learningObjective;
  late final List<SkillsModel> skills;
  late final List<MethodologyModel> methodologies;
  late final List<SubTopicModel> subTopics;
  late final String id;

  TopicModel.fromJson(Map<String, dynamic> json) {
    topicName = json['topicName'];
    learningObjective = json['learningObjective'];
    skills =
        List.from(json['skills']).map((e) => SkillsModel.fromJson(e)).toList();
    methodologies = List.from(json['methodologies'])
        .map((e) => MethodologyModel.fromJson(e))
        .toList();
    subTopics = List.from(json['subTopics'])
        .map((e) => SubTopicModel.fromJson(e))
        .toList();
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['topicName'] = topicName;
    data['learningObjective'] = learningObjective;
    data['_id'] = id;
    return data;
  }
}

class SkillsModel {
  SkillsModel({
    required this.name,
    required this.fileName,
    required this.id,
  });
  late final String name;
  late final String fileName;
  late final String id;

  SkillsModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    fileName = json['fileName'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['fileName'] = fileName;
    data['_id'] = id;
    return data;
  }
}

class MethodologyModel {
  MethodologyModel({
    required this.name,
    required this.fileName,
    required this.id,
  });
  late final String name;
  late final String fileName;
  late final String id;

  MethodologyModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    fileName = json['fileName'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['fileName'] = fileName;
    data['_id'] = id;
    return data;
  }
}

class SubTopicModel {
  SubTopicModel({
    required this.name,
    required this.description,
    required this.id,
  });
  late final String name;
  late final String description;
  late final List<TabModel> tabs;
  late final String id;

  SubTopicModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    description = json['description'] ?? "";
    tabs = List.from(json['tabs']).map((e) => TabModel.fromJson(e)).toList();
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['_id'] = id;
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
  late final List<PageModel> page;

  TabModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    page = List.from(json['page']).map((e) => PageModel.fromJson(e)).toList();
    page.sort((a, b) => a.priorityOrder.compareTo(b.priorityOrder));
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['_id'] = id;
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
    content = jsonEncode(json['content']);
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
