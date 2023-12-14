import 'package:caprics/models/courseOverviewModels/topic_level_model.dart';

class SubtopicLevelModel {
  SubTopicId? subTopicId;
  List<Categories>? categories;
  String? sId;

  SubtopicLevelModel({this.subTopicId, this.categories, this.sId});

  SubtopicLevelModel.fromJson(Map<String, dynamic> json) {
    subTopicId = json['subTopicId'] != null
        ? SubTopicId.fromJson(json['subTopicId'])
        : null;
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
      });
    }
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (subTopicId != null) {
      data['subTopicId'] = subTopicId!.toJson();
    }
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    data['_id'] = sId;
    return data;
  }
}

class SubTopicId {
  String? id;
  String? topicId;
  String? name;

  SubTopicId({this.id, this.topicId, this.name});

  SubTopicId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    topicId = json['topicId'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['topicId'] = topicId;
    data['name'] = name;
    return data;
  }
}

// class Categories {
//   CategoryId? categoryId;
//   List<Courses>? courses;
//   String? sId;

//   Categories({this.categoryId, this.courses, this.sId});

//   Categories.fromJson(Map<String, dynamic> json) {
//     categoryId = json['categoryId'] != null
//         ? CategoryId.fromJson(json['categoryId'])
//         : null;
//     if (json['courses'] != null) {
//       courses = <Courses>[];
//       json['courses'].forEach((v) {
//         courses!.add(Courses.fromJson(v));
//       });
//     }
//     sId = json['_id'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     if (categoryId != null) {
//       data['categoryId'] = categoryId!.toJson();
//     }
//     if (courses != null) {
//       data['courses'] = courses!.map((v) => v.toJson()).toList();
//     }
//     data['_id'] = sId;
//     return data;
//   }
// }

// class CategoryId {
//   String? sId;
//   String? name;
//   String? status;
//   String? topicAliasSingular;
//   String? topicAliasPlural;
//   String? subTopicAliasSingular;
//   String? subTopicAliasPlural;
//   String? courseAliasSingular;
//   String? courseAliasPlural;
//   String? colorCode;
//   String? logo;

//   CategoryId(
//       {this.sId,
//       this.name,
//       this.status,
//       this.topicAliasSingular,
//       this.topicAliasPlural,
//       this.subTopicAliasSingular,
//       this.subTopicAliasPlural,
//       this.courseAliasSingular,
//       this.courseAliasPlural,
//       this.colorCode,
//       this.logo});

//   CategoryId.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     status = json['status'];
//     topicAliasSingular = json['topicAliasSingular'];
//     topicAliasPlural = json['topicAliasPlural'];
//     subTopicAliasSingular = json['subTopicAliasSingular'];
//     subTopicAliasPlural = json['subTopicAliasPlural'];
//     courseAliasSingular = json['courseAliasSingular'];
//     courseAliasPlural = json['courseAliasPlural'];
//     colorCode = json['colorCode'];
//     logo = json['logo'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['name'] = name;
//     data['status'] = status;
//     data['topicAliasSingular'] = topicAliasSingular;
//     data['topicAliasPlural'] = topicAliasPlural;
//     data['subTopicAliasSingular'] = subTopicAliasSingular;
//     data['subTopicAliasPlural'] = subTopicAliasPlural;
//     data['courseAliasSingular'] = courseAliasSingular;
//     data['courseAliasPlural'] = courseAliasPlural;
//     data['colorCode'] = colorCode;
//     data['logo'] = logo;
//     return data;
//   }
// }

// class Courses {
//   String? sId;
//   String? name;
//   String? fileName;

//   Courses({this.sId, this.name, this.fileName});

//   Courses.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     fileName = json['fileName'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['name'] = name;
//     data['fileName'] = fileName;
//     return data;
//   }
// }
