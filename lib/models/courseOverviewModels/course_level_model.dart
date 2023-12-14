// class CourseLevelModel {
//   CategoryId? categoryId;
//   List<Courses>? courses;
//   String? sId;

//   CourseLevelModel({this.categoryId, this.courses, this.sId});

//   CourseLevelModel.fromJson(Map<String, dynamic> json) {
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
//     final Map<String, dynamic> data = Map<String, dynamic>();
//     data['_id'] = sId;
//     data['name'] = name;
//     data['fileName'] = fileName;
//     return data;
//   }
// }
