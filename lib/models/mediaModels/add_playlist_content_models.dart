import 'package:caprics/models/mediaModels/thumbnailAndDocumentModel.dart';

class AddPlayListContentModels {
  String? status;
  String? message;
  List<Content>? content;

  AddPlayListContentModels({
    this.status,
    this.message,
    this.content
  });

  AddPlayListContentModels.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['content'] != null) {
      content = <Content>[];
      json['content'].forEach((v) {
        content!.add(Content.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (content != null) {
      data['content'] = content!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Content {
  ThumbnailAndDocumentModel? thumbnail;
  String? sId;
  String? title;
  String? description;
  String? contentUrl;
  String? contentType;
  String? videoType;
  String? visibility;
  String? contentCategory;

  Content(
      {
        this.thumbnail,
        this.sId,
        this.title,
        this.description,
        this.contentUrl,
        this.contentType,
        this.videoType,
        this.visibility,
        this.contentCategory
      });

  Content.fromJson(Map<String, dynamic> json) {
    thumbnail = json['thumbnail'] != null
        ? ThumbnailAndDocumentModel.fromJson(json['thumbnail'])
        : null;
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    contentUrl = json['contentUrl'];
    contentType = json['contentType'];
    videoType = json['videoType'];
    visibility = json['visibility'];
    contentCategory = json['contentCategory'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (thumbnail != null) {
      data['thumbnail'] = thumbnail!.toJson();
    }
    data['_id'] = sId;
    data['title'] = title;
    data['description'] = description;
    data['contentUrl'] = contentUrl;
    data['contentType'] = contentType;
    data['videoType'] = videoType;
    data['visibility'] = visibility;
    data['contentCategory'] = contentCategory;
    return data;
  }
}

// class Thumbnail {
//   String? originalName;
//   String? fileName;
//   String? filePath;
//
//   Thumbnail({this.originalName, this.fileName, this.filePath});
//
//   Thumbnail.fromJson(Map<String, dynamic> json) {
//     originalName = json['originalName'];
//     fileName = json['fileName'];
//     filePath = json['filePath'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final data = <String, dynamic>{};
//     data['originalName'] = originalName;
//     data['fileName'] = fileName;
//     data['filePath'] = filePath;
//     return data;
//   }
// }
