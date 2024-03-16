class CoursePlannerUpdateProgressModel {
  String? id, coursePlannerId, descriptionId, sectionId;

  CoursePlannerUpdateProgressModel({
    this.id,
    this.coursePlannerId,
    this.descriptionId,
    this.sectionId
  });

  CoursePlannerUpdateProgressModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    coursePlannerId = json['coursePlannerId']['_id'];
    descriptionId = json['descriptionId'];
    sectionId = json['sectionId']['_id'];
  }
}