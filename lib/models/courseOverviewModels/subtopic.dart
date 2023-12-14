class SubtopicModel {
  SubtopicModel({
    required this.id,
    required this.topicId,
    required this.name,
    required this.createdAt,
    required this.createdBy,
    required this.V,
  });
  late final String id;
  late final String topicId;
  late final String name;
  late final String createdAt;
  late final String createdBy;
  late final int V;

  SubtopicModel.fromJson(Map<String, dynamic> json){
    id = json['_id'];
    topicId = json['topicId'];
    name = json['name'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    V = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['topicId'] = topicId;
    data['name'] = name;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = V;
    return data;
  }
}