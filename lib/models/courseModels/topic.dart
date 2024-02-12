class TopicModel {
  TopicModel({
    required this.id,
    required this.courseId,
    required this.topicName,
    required this.learningObjective,
    required this.skills,
    required this.methodologies,
    required this.createdAt,
    required this.createdBy,
    required this.V,
  });
  late final String id;
  late final String courseId;
  late final String topicName;
  late final String learningObjective;
  late final List<String> skills;
  late final List<String> methodologies;
  late final String createdAt;
  late final String createdBy;
  late final int V;

  TopicModel.fromJson(Map<String, dynamic> json){
    id = json['_id'];
    courseId = json['courseId']['_id'];
    topicName = json['topicName'];
    learningObjective = json['learningObjective'];
    skills = List.castFrom<dynamic, String>(json['skills']);
    methodologies = List.castFrom<dynamic, String>(json['methodologies']);
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    V = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['courseId'] = courseId;
    data['topicName'] = topicName;
    data['learningObjective'] = learningObjective;
    data['skills'] = skills;
    data['methodologies'] = methodologies;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = V;
    return data;
  }
}