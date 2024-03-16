import 'package:caprics/models/mediaModels/thumbnail.dart';

// class ContentModel {
//   late final String thumbnail;
//   late final String title;
//   late final String contentUrl;
//   late final String videoType;
//   late final String description;
//
//   ContentModel({required this.thumbnail});
//
//   ContentModel.fromJson(Map<String, dynamic> json) {
//     print("CONTENT $json");
//     thumbnail = json['thumbnail']['fileName'];
//     title = json['title'];
//     contentUrl = json['contentUrl'];
//     videoType = json['videoType'] ?? "";
//     description = json['description'];
//   }
// }

class ContentIdModel {
  Thumbnail? thumbnail;
  String? id;
  String? boardId;
  String? classId;
  String? subjectId;
  String? versionId;
  String? title;
  String? description;
  String? contentUrl;
  List<String>? accessibility;
  String? contentCategory;
  String? contentType;
  String? videoType;
  List<String>? tags;
  String? visibility;
  String? createdAt;
  String? createdByName;
  String? createdBy;
  int? v;

  ContentIdModel({
    this.thumbnail,
    this.id,
    this.boardId,
    this.classId,
    this.subjectId,
    this.versionId,
    this.title,
    this.description,
    this.contentUrl,
    this.accessibility,
    this.contentCategory,
    this.contentType,
    this.videoType,
    this.tags,
    this.visibility,
    this.createdAt,
    this.createdByName,
    this.createdBy,
    this.v
  });

  ContentIdModel.fromJson(Map<String, dynamic> json) {
    thumbnail = json['thumbnail'] != null
        ? Thumbnail.fromJson(json['thumbnail'])
        : null;
    id = json['_id'];
    boardId = json['boardId'];
    classId = json['classId'];
    subjectId = json['subjectId'];
    versionId = json['versionId'];
    title = json['title'];
    description = json['description'];
    contentUrl = json['contentUrl'];
    accessibility = json['accessibility'].cast<String>();
    contentCategory = json['contentCategory'];
    contentType = json['contentType'];
    videoType = json['videoType'];
    tags = json['tags'].cast<String>();
    visibility = json['visibility'];
    createdAt = json['createdAt'];
    createdByName = json['createdByName'];
    createdBy = json['createdBy'];
    v = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (thumbnail != null) {
      data['thumbnail'] = thumbnail!.toJson();
    }
    data['_id'] = id;
    data['boardId'] = boardId;
    data['classId'] = classId;
    data['subjectId'] = subjectId;
    data['versionId'] = versionId;
    data['title'] = title;
    data['description'] = description;
    data['contentUrl'] = contentUrl;
    data['accessibility'] = accessibility;
    data['contentCategory'] = contentCategory;
    data['contentType'] = contentType;
    data['videoType'] = videoType;
    data['tags'] = tags;
    data['visibility'] = visibility;
    data['createdAt'] = createdAt;
    data['createdByName'] = createdByName;
    data['createdBy'] = createdBy;
    data['__v'] = v;
    return data;
  }
}
