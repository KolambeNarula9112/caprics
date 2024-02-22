class NewCourseModel {
  String? boardId;
  String? classId;
  String? subjectId;
  String? courseCategoryId;
  String? versionId;
  String? name;
  String? originalName;
  String? fileName;
  String? filePath;
  String? status;
  String? modeOfDelivery;
  List<String>? accessibility;
  String? language;
  String? level;
  String? durationUnit;
  int? durationValue;
  List<KnowledgeGained>? knowledgeGained;
  String? outcome;
  String? createdAt;
  String? createdBy;
  String? updatedBy;
  String? id;
  int? v;

  NewCourseModel({
    this.boardId,
    this.classId,
    this.subjectId,
    this.courseCategoryId,
    this.versionId,
    this.name,
    this.originalName,
    this.fileName,
    this.filePath,
    this.status,
    this.modeOfDelivery,
    this.accessibility,
    this.language,
    this.level,
    this.durationUnit,
    this.durationValue,
    this.knowledgeGained,
    this.outcome,
    this.createdAt,
    this.createdBy,
    this.updatedBy,
    this.id,
    this.v
  });

  NewCourseModel.fromJson(Map<String, dynamic> json) {
    boardId = json['boardId'];
    classId = json['classId']; //['_id'];
    subjectId = json['subjectId'];
    courseCategoryId = json['courseCategoryId'];
    versionId = json['versionId'];
    name = json['name'];
    originalName = json['originalName'];
    fileName = json['fileName'];
    filePath = json['filePath'];
    status = json['status'];
    modeOfDelivery = json['modeOfDelivery'];
    if(json['accessibility'] != null) {
      accessibility = List<String>.from(json['accessibility'].map((e) => e)).toList();
    } else {
      accessibility = [];
    }
    language = json['language'];
    level = json['level'];
    durationUnit = json['durationUnit'];
    durationValue = json['durationValue'];
    if (json['knowledgeGained'] != null) {
      knowledgeGained = <KnowledgeGained>[];
      json['knowledgeGained'].forEach((v) {
        knowledgeGained!.add(KnowledgeGained.fromJson(v));
      });
    }
    outcome = json['outcome'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    id = json['_id'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['boardId'] = boardId;
    data['classId'] = classId;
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
    if (knowledgeGained != null) {
      data['knowledgeGained'] =
          knowledgeGained!.map((v) => v.toJson()).toList();
    }
    data['outcome'] = outcome;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['updatedBy'] = updatedBy;
    data['_id'] = id;
    data['__v'] = v;
    return data;
  }
}

class KnowledgeGained {
  String? name;
  int? points;
  String? id;

  KnowledgeGained({this.name, this.points, this.id});

  KnowledgeGained.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    points = json['points'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['points'] = points;
    data['id'] = id;
    return data;
  }
}
