import 'package:caprics/models/courseModels/course_knowledge_gained.dart';
import 'package:caprics/models/courseModels/grade.dart';
import 'package:caprics/models/courseModels/subject.dart';


class CourseModel {
  CourseModel({
    required this.id,
    required this.boardId,
    required this.gradeId,
    required this.subjectId,
    required this.courseCategoryId,
    required this.versionId,
    required this.name,
    required this.originalName,
    required this.fileName,
    required this.filePath,
    required this.status,
    required this.modeOfDelivery,
    required this.accessibility,
    this.isPrePrimary,
    required this.language,
    required this.level,
    required this.durationUnit,
    required this.durationValue,
    required this.knowledgeGained,
    required this.outcome,
    required this.createdAt,
    required this.createdBy,
    required this.V,
    this.bundleId
  });
  late final String id;
  late final String boardId;
  late final CourseGradeId gradeId;
  late final CourseSubjectId subjectId;
  late final String courseCategoryId;
  late final String versionId;
  late final String name;
  late final String originalName;
  late final String fileName;
  late final String filePath;
  late final String status;
  late final String modeOfDelivery;
  late final List<String> accessibility;
  bool? isPrePrimary;
  late final String language;
  late final String level;
  late final String durationUnit;
  late final int durationValue;
  late final List<CourseKnowledgeGained> knowledgeGained;
  late final String outcome;
  late final String createdAt;
  late final String createdBy;
  late final int V;
  String? bundleId;

  CourseModel.fromJson(Map<String, dynamic> json){
    // debugPrint('enter 3');
    id = json['_id'] ?? '';
    boardId = json['boardId'] ?? '';
    gradeId = CourseGradeId.fromJson(json['classId']);
    subjectId = CourseSubjectId.fromJson(json['subjectId'] ?? {});
    courseCategoryId = json['courseCategoryId'] ?? '';
    versionId = json['versionId'] ?? '';
    name = json['name'] ?? '';
    originalName = json['originalName'] ?? '';
    fileName = json['fileName'] ?? '';
    filePath = json['filePath'] ?? '';
    status = json['status'] ?? '';
    modeOfDelivery = json['modeOfDelivery'] ?? '';
    isPrePrimary = json['isPrePrimary'];
    if(json['accessibility'] != null) {
      // debugPrint('!@# ${convert.jsonDecode(json['accessibility']).ru}');
      if(json['accessibility'].runtimeType == String) {
        accessibility = [json['accessibility']];
      } else {
        accessibility = List<String>.from(json['accessibility'].map((e) => e)).toList();
      }
    } else {
      accessibility = [];
    }
    language = json['language'] ?? '';
    level = json['level'] ?? '';
    durationUnit = json['durationUnit'] ?? '';
    durationValue = json['durationValue'] ?? -1;
    knowledgeGained = List.from(json['knowledgeGained'])
        .map((e) => CourseKnowledgeGained.fromJson(e))
        .toList();
    outcome = json['outcome'] ?? '';
    createdAt = json['createdAt'] ?? 'createdAt';
    createdBy = json['createdBy'] ?? 'createdBy';
    V = json['__v'] ?? 'V';
    bundleId = json['bundleId'];
    // debugPrint('exit 3');
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['boardId'] = boardId;
    data['classId'] = gradeId.toJson();
    data['subjectId'] = subjectId.toJson();
    data['courseCategoryId'] = courseCategoryId;
    data['versionId'] = versionId;
    data['name'] = name;
    data['originalName'] = originalName;
    data['fileName'] = fileName;
    data['filePath'] = filePath;
    data['status'] = status;
    data['modeOfDelivery'] = modeOfDelivery;
    if(isPrePrimary != null) {
      data['isPrePrimary'] = isPrePrimary;
    }
    data['accessibility'] = accessibility;
    data['language'] = language;
    data['level'] = level;
    data['durationUnit'] = durationUnit;
    data['durationValue'] = durationValue;
    data['knowledgeGained'] = knowledgeGained.map((e) => e.toJson()).toList();
    data['outcome'] = outcome;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = V;
    return data;
  }
}


