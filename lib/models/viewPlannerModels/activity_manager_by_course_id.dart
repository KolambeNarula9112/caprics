import 'package:caprics/models/courseModels/grade.dart';
import 'package:caprics/models/courseModels/skills.dart';
import 'package:caprics/models/course_details_model.dart';

class ActivityManager{
  String? id, name, status;
  List<CourseGradeId>? grade;
  List<SkillsModel>? skills, intelligence;
  List<Tabs>? tabs;

  ActivityManager.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    status = json['status'];
 //   grade = json['classId']!= null? CourseGradeId.fromJson(json['classId']): null;
    if(json['grade'] != null) {
      grade = List.from(json['grade']).map((e) => CourseGradeId.fromJson(e)).toList();
    }
    if(json['intelligence'] != null) {
      intelligence = List.from(json['intelligence']).map((e) => SkillsModel.fromJson(e)).toList();
    }
    if(json['skills'] != null) {
      skills = List.from(json['skills']).map((e) => SkillsModel.fromJson(e)).toList();
    }
    if(json['tabs'] != null) {
      tabs = List.from(json['tabs']).map((e) => Tabs.fromJson(e)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['status'] = status;
    if(grade != null) {
      data['classId'] = grade!.map((e) => e.toJson()).toList();
    }
    if(intelligence != null) {
      data['intelligence'] = intelligence!.map((v) => v.toJson()).toList();
    }
    if(skills != null) {
      data['skills'] = skills!.map((v) => v.toJson()).toList();
    }
    if(tabs != null) {
      data['tabs'] = tabs!.map((e) => e.toJson()).toList();
    }
    return data;
  }
}

class Tabs {
  Tabs({
    this.name,
    this.id,
    this.page
  });
  String? name, id;
  List<PageModel>? page;

  Tabs.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    if(json['content'] != null) {
      page = List.from(json['content']).map((e) => PageModel.fromJson(e)).toList();
      page?.sort((a, b) => a.priorityOrder.compareTo(b.priorityOrder));
    }
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['_id'] = id;
    if(page != null) {
      data['content'] = List.from(page!.map((e) => e.toJson())).toList();
    }
    return data;
  }
}

