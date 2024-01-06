class CourseProgressModel {
  String? message;
  String? courseId;
  List<CourseProgress>? courseProgress;

  CourseProgressModel({this.message, this.courseId, this.courseProgress});

  CourseProgressModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    courseId = json['courseId'];
    if (json['courseProgress'] != null) {
      courseProgress = <CourseProgress>[];
      json['courseProgress'].forEach((v) {
        courseProgress!.add(CourseProgress.fromJson(v));
      });
    }
  }
}

class CourseProgress {
  Topic? topic;
  List<SubTopics>? subTopics;
  List<int>? progress;

  CourseProgress({this.topic, this.subTopics, this.progress});

  CourseProgress.fromJson(Map<String, dynamic> json) {
    // topic = json['topic'] != null ? Topic.fromJson(json['topic']) : null;
    // if (json['subTopics'] != null) {
    //   subTopics = <SubTopics>[];
    //   json['subTopics'].forEach((v) {
    //     subTopics!.add(SubTopics.fromJson(v));
    //   });
    // }
    progress = json['progress'].cast<int>();
  }
}

class Topic {
  String? sId;
  String? name;

  Topic({this.sId, this.name});

  Topic.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
  }

}

class SubTopics {
  String? sId;
  String? name;

  SubTopics({this.sId, this.name});

  SubTopics.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
  }
}