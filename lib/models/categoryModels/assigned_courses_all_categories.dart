import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/categoryModels/course_category.dart';

class AssignedCoursesAllCategoriesModel {
  AssignedCoursesAllCategoriesModel(
      {required this.id,
      required this.branch,
      required this.bundle,
      this.sectionsAccess});

  late final String id;
  late final String branch;
  BundleModel? bundle;
  List<SectionAccessModel>? sectionsAccess;

  AssignedCoursesAllCategoriesModel.fromJson(Map<String, dynamic> json) {
    // print("JSON : $json");
    // debugPrint('enter 1');
    id = json['_id'];
    branch = json['branch'];
    if (json['bundle'] != null) {
      bundle = BundleModel.fromJson(json['bundle']);
    }
    if (json['sections'] != null) {
      sectionsAccess = <SectionAccessModel>[];
      json['sections'].forEach((v) {
        sectionsAccess!.add(SectionAccessModel.fromJson(v));
      });
    }
    // debugPrint('exit 1');
  }
}

class BundleModel {
  late final String id;
  late final String name;
  late final List<CourseCategoryModel> courseCategoryIds;
  late final List<CourseModel> courses;

  BundleModel(
      {required this.id,
      required this.name,
      required this.courses,
      required this.courseCategoryIds});

  BundleModel.fromJson(Map<String, dynamic> json) {
    // debugPrint('enter 2');
    id = json['_id'];
    name = json['name'];
    courses =
        List.from(json['courses']).map((e) => CourseModel.fromJson(e)).toList();
    courseCategoryIds = List.from(json['courseCategoryId'])
        .map((e) => CourseCategoryModel.fromJson(e))
        .toList();
    // debugPrint('exit 2');
  }
}

class SectionAccessModel {
  SectionId? sectionId;
  String? teacherId;
  bool? viewCourse;
  bool? assignCourse;
  bool? updateProgress;

  SectionAccessModel(
      {this.sectionId,
      this.teacherId,
      this.viewCourse,
      this.assignCourse,
      this.updateProgress});

  SectionAccessModel.fromJson(Map<String, dynamic> json) {
    if (json['sectionId'] != null) {
      sectionId = SectionId.fromJson(json['sectionId']);
    }
    teacherId = json['teacherId'];
    viewCourse = json['viewCourse'];
    assignCourse = json['assignCourse'];
    updateProgress = json['updateProgess'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sectionId'] = sectionId?.toJson();
    data['teacherId'] = teacherId;
    data['viewCourse'] = viewCourse;
    data['assignCourse'] = assignCourse;
    data['updateProgess'] = updateProgress;
    return data;
  }
}

class SectionId {
  String? id;
  String? sectionName;

  SectionId({this.id, this.sectionName});

  SectionId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    sectionName = json['sectionName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['sectionName'] = sectionName;
    return data;
  }
}
