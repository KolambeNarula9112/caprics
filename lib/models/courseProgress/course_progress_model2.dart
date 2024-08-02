import 'dart:developer';

class PrimaryCourseProgressModel{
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
  final String fileName;
  final int durationValue;
  final int totalSubtopics;
  final int completedSubtopics;
  final int progress;
  final bool isPrePrimary;
  final DateTime updatedAt;
  final DateTime createdAt;
  final List<String> accessibility;
  final List<KnowledgeGained2> knowledgeGained;
  final List<Topic2> topics;

  PrimaryCourseProgressModel({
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
    required this.fileName,
    required this.durationValue,
    required this.totalSubtopics,
    required this.completedSubtopics,
    required this.progress,
    required this.isPrePrimary,
    required this.updatedAt,
    required this.createdAt,
    required this.accessibility,
    required this.knowledgeGained,
    required this.topics,
  });

  factory PrimaryCourseProgressModel.fromJSON(Map<String,dynamic> json){
    return PrimaryCourseProgressModel(
        id : json.containsKey('id') ? json['id'] ?? 'NA' : 'NA' ,
        boardId : json.containsKey('boardId') ? json['boardId'] ?? 'NA' : 'NA' ,
        classId : json.containsKey('classId') ? json['classId'] ?? 'NA' : 'NA' ,
        subjectId : json.containsKey('subjectId') ? json['subjectId'] ?? 'NA' : 'NA' ,
        courseCategoryId : json.containsKey('courseCategoryId') ? json['courseCategoryId'] ?? 'NA' : 'NA' ,
        versionId : json.containsKey('versionId') ? json['versionId'] ?? 'NA' : 'NA' ,
        name : json.containsKey('name') ? json['name'] ?? 'NA' : 'NA' ,
        status : json.containsKey('status') ? json['status'] ?? 'NA' : 'NA' ,
        modeOfDelivery : json.containsKey('modeOfDelivery') ? json['modeOfDelivery'] ?? 'NA' : 'NA' ,
        language : json.containsKey('language') ? json['language'] ?? 'NA' : 'NA' ,
        level : json.containsKey('level') ? json['level'] ?? 'NA' : 'NA' ,
        durationUnit : json.containsKey('durationUnit') ? json['durationUnit'] ?? 'NA' : 'NA' ,
        outcome : json.containsKey('outcome') ? json['outcome'] ?? 'NA' : 'NA' ,
        fileName : json.containsKey('fileName') ? json['fileName'] ?? 'NA' : 'NA' ,
        durationValue : json.containsKey('durationValue') ? int.tryParse(json['durationValue'].toString()) ?? 0 : 0 ,
        totalSubtopics : json.containsKey('totalSubtopics') ? int.tryParse(json['totalSubtopics'].toString()) ?? 0 : 0 ,
        completedSubtopics : json.containsKey('completedSubtopics') ? int.tryParse(json['completedSubtopics'].toString()) ?? 0 : 0 ,
        progress : json.containsKey('progress') ? int.tryParse(json['progress'].toString()) ?? 0 : 0 ,
        isPrePrimary : json.containsKey('isPrePrimary') ? json['isPrePrimary'] ?? true : true,
        updatedAt : json.containsKey('updatedAt') ? DateTime.tryParse(json['updatedAt']) ?? DateTime(2024) :DateTime(2024),
        createdAt : json.containsKey('createdAt') ? DateTime.tryParse(json['createdAt']) ?? DateTime(2024) :DateTime(2024),
        accessibility : json.containsKey('accessibility')
            ?
        json['accessibility'] is List ? json['accessibility'].cast<String>() : [json['accessibility'].toString() ]
            :
        <String>[],
        knowledgeGained : json.containsKey('knowledgeGained')
            ? json['knowledgeGained'].map( (e) => KnowledgeGained2.fromJSON(e) ).toList().cast<KnowledgeGained2>()
            : <KnowledgeGained2>[],
        topics : json.containsKey('topics')
            ? json['topics'].map( (e) => Topic2.fromJSON(e) ).toList().cast<Topic2>()
            : <Topic2>[],
    );
  }


}

class KnowledgeGained2{
  final String name;
  final int points;
  final String id;

  KnowledgeGained2({required this.name, required this.points, required this.id});

  factory KnowledgeGained2.fromJSON(Map<String,dynamic> json){
    return KnowledgeGained2(
      name: json.containsKey('name') ? json['name'] ?? 'NA' : 'NA' ,
      id: json.containsKey('name') ? json['name'] ?? 'NA' : 'NA' ,
      points: json.containsKey('points') ? int.tryParse(json['points'].toString()) ?? 0  : 0 ,
    );
  }
}

class Topic2{
  final String id;
  final String topicName;
  final String learningObjective;
  final List<SubTopic2> subtopics;
  final int duration;
  final int totalSubtopics;
  final int completedSubtopics;

  Topic2({
    required this.id,
    required this.topicName,
    required this.learningObjective,
    required this.subtopics,
    required this.duration,
    required this.totalSubtopics,
    required this.completedSubtopics,
  });

  factory Topic2.fromJSON(Map<String,dynamic> json){
    return Topic2(
        id : json.containsKey('id') ? json['id'] ?? 'NA' : 'NA',
        topicName : json.containsKey('topicName') ? json['topicName'] ?? 'NA' : 'NA',
        learningObjective : json.containsKey('learningObjective') ? json['learningObjective'] ?? 'NA' : 'NA',
        subtopics : json.containsKey('subtopics')
            ? json['subtopics'].map( (e) => SubTopic2.fromJSON(e) ).toList().cast<SubTopic2>()
            : <SubTopic2>[],
        duration : json.containsKey('duration') ? json['duration'] ?? 0 : 0,
        totalSubtopics : json.containsKey('totalSubtopics') ? json['totalSubtopics'] ?? -1 : -1,
        completedSubtopics : json.containsKey('completedSubtopics') ? json['completedSubtopics'] ?? -1 : -1,

    );
  }

}

class SubTopic2{
  final String id;
  final String name;
  final bool visibility;
  final bool isCompleted;

  SubTopic2({required this.id, required this.name, required this.visibility, required this.isCompleted});

  factory SubTopic2.fromJSON(Map<String,dynamic> json){
    return SubTopic2(
      id: json.containsKey('_id') ? json['_id'] ?? 'NA' : 'NA',
      name: json.containsKey('name') ? json['name'] ?? 'NA' : 'NA',
      visibility: json.containsKey('visibility') ? json['visibility'] ?? true : true,
      isCompleted: json.containsKey('isCompleted') ? json['isCompleted'] ?? false : false,
    );
  }
}
