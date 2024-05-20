class TopicsAndConceptsModel {
  String? id, topicName;
  List<ConceptModel> concepts = [];

  TopicsAndConceptsModel({
    this.id, this.topicName, required this.concepts
  });

  TopicsAndConceptsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    topicName = json['topicName'];
    if(json['concepts'] != null) {
      concepts = List.from(json['concepts']).map((e) => ConceptModel.fromJson(e)).toList();
    }
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['id'] = id;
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
    id = json['id'];
    conceptName = json['conceptName'];
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data['id'] = id;
    data['conceptName'] = conceptName;
    return data;
  }
}