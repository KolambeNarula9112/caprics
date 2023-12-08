import 'package:caprics/models/gradeModels/section.dart';

class GradeModel{
  late final String id;
  late final String branchId;
  late final String classId;
  late final String sectionName;
  late final String classTeacherId;
  late final int V;
  late final int studentCount;
  late final List<Section> sections;
  late final String instituteId;
  late final String gradeName;

  GradeModel({
    required this.id,
    required this.branchId,
    required this.classId,
    required this.sectionName,
    required this.classTeacherId,
    required this.V,
    required this.studentCount,
    required this.sections,
    required this.instituteId,
    required this.gradeName
  });

  GradeModel.fromJson(Map<String, dynamic> json){
    id = json['_id'];
    branchId = json['branchId'];
    classId = json['classId'];
    sectionName = json['sectionName'];
    classTeacherId = json['classTeacherId'];
    V = json['__v'];
    studentCount = json['studentCount'];
    sections = List.from(json['sections']).map((e) => Section.fromJson(e)).toList();
    instituteId = json['instituteId'];
    gradeName = json['className'];
  }
}