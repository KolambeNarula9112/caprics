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
  late final String durationValue;
  late final List<CourseKnowledgeGained> knowledgeGained;
  late final String outcome;
  late final String durationUnit;
  late final String level;
  late final String durationUnit;
  late final String level;
  late final String durationUnit;
  late final String level;
  late final String durationUnit;
  late final String level;
  late final String durationUnit;
  late final String id;

  CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    boardId = json['boardId'];
    classId = json['classId'];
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
    required this.fileName,
    required this.id,
  });
  late final String name;
  late final String fileName;
  late final List<TabModel> tabs;
  late final String id;

  SubTopicModel.fromJson(Map<String, dynamic> json) {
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

class TabModel {
  TabModel({
    required this.name,
    required this.fileName,
    required this.id,
  });
  late final String name;
  late final String fileName;
  late final String id;
  late final List<PageModel> page;

  TabModel.fromJson(Map<String, dynamic> json) {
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

class PageModel {
  PageModel({
    required this.type,
    required this.content,
    required this.priorityOrder,
    required this.id,
  });
  late final String type;
  late final String content;
  late final int priorityOrder;
  late final String id;

  PageModel.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    content = json['content'];
    priorityOrder = json['priorityOrder'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['type'] = type;
    data['content'] = content;
    data['priorityOrder'] = priorityOrder;
    data['_id'] = id;
    return data;
  }
}
