class CoursePlannerByCourseIdModel {
  String? id;
  List<Details>? details;

  CoursePlannerByCourseIdModel({this.id, this.details});

  CoursePlannerByCourseIdModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(Details.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    if (details != null) {
      data['details'] = details!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Details {
  String? name;
  int? dayOrder;
  String? day;
  String? id;

  Details({this.name, this.dayOrder, this.day, this.id});

  Details.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    dayOrder = json['dayOrder'];
    day = json['day'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['dayOrder'] = dayOrder;
    data['day'] = day;
    data['_id'] = id;
    return data;
  }
}
