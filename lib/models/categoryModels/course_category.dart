class CourseCategoryModel {
  CourseCategoryModel(
      {required this.id,
      required this.name,
      required this.status,
      required this.topicAliasSingular,
      required this.topicAliasPlural,
      required this.subTopicAliasSingular,
      required this.subTopicAliasPlural,
      required this.createdBy,
      required this.createdAt,
      required this.updatedAt,
      required this.V,
      required this.colorCode,
      required this.courseAliasPlural,
      required this.courseAliasSingular,
      required this.logo});
  late final String id;
  late final String name;
  late final String status;
  late final String topicAliasSingular;
  late final String topicAliasPlural;
  late final String subTopicAliasSingular;
  late final String subTopicAliasPlural;
  late final String createdBy;
  late final String createdAt;
  late final String updatedAt;
  late final int V;
  late final String colorCode;
  late final String courseAliasPlural;
  late final String courseAliasSingular;
  late final String logo;

  CourseCategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    status = json['status'];
    topicAliasSingular = json['topicAliasSingular'];
    topicAliasPlural = json['topicAliasPlural'];
    subTopicAliasSingular = json['subTopicAliasSingular'];
    subTopicAliasPlural = json['subTopicAliasPlural'];
    createdBy = json['createdBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    V = json['__v'];
    colorCode = json['colorCode'] ?? '#FFFFFF';
    courseAliasPlural = json['courseAliasPlural'] ?? 'Courses';
    courseAliasSingular = json['courseAliasSingular'] ?? 'Course';
    logo = json['logo'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['status'] = status;
    data['topicAliasSingular'] = topicAliasSingular;
    data['topicAliasPlural'] = topicAliasPlural;
    data['subTopicAliasSingular'] = subTopicAliasSingular;
    data['subTopicAliasPlural'] = subTopicAliasPlural;
    data['createdBy'] = createdBy;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = V;
    data['colorCode'] = colorCode;
    data['courseAliasPlural'] = courseAliasPlural;
    data['courseAliasSingular'] = courseAliasSingular;
    return data;
  }
}
