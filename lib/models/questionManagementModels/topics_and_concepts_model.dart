class TopicModel {
  String? id, topicName, courseId;
  List<ConceptModel> concepts = [];

  TopicModel({
    this.id, this.topicName, this.courseId, required this.concepts
  });

  TopicModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    topicName = json['topicName'];
    if(json['courseId'] != null) {
      courseId = json['courseId']['_id'];
    }
    if(json['concepts'] != null) {
      concepts = List.from(json['concepts']).map((e) => ConceptModel.fromJson(e)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['_id'] = id;
    data['topicName'] = topicName;
    if(concepts.isNotEmpty) {
      data['concepts'] = concepts.map((e) => e.toJson()).toList();
    }
    return data;
  }

}

class ConceptModel {
  String? id, conceptName;

  ConceptModel({
    this.id,
    this.conceptName
  });

  ConceptModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    conceptName = json['conceptName'];
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['_id'] = id;
    data['conceptName'] = conceptName;
    return data;
  }
}