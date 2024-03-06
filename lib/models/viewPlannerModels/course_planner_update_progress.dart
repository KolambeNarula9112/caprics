class CoursePlannerUpdateProgressModel {
  String? coursePlannerId, descriptionId, sectionId;

  CoursePlannerUpdateProgressModel({
    this.coursePlannerId,
    this.descriptionId,
    this.sectionId
  });

  CoursePlannerUpdateProgressModel.fromJson(Map<String, dynamic> json) {
    coursePlannerId = json['coursePlannerId']['_id'];
    descriptionId = json['descriptionId'];
    sectionId = json['sectionId']['_id'];
  }
}