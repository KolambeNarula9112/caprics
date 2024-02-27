
class RecentViewedContentModel {
  String? sId;
  String? userId;
  ContentId? contentId;
  String? startDateTime;
  String? endDate;
  int? lastPositionInSec;

  RecentViewedContentModel({
    this.sId,
    this.userId,
    this.contentId,
    this.startDateTime,
    this.endDate,
    this.lastPositionInSec,
  });

  RecentViewedContentModel.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    contentId = json['contentId'] != null
        ? ContentId.fromJson(json['contentId'])
        : null;
    startDateTime = json['startDateTime'];
    endDate = json['endDate'];
    lastPositionInSec = json['lastPositionInSec'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    if (contentId != null) {
      data['contentId'] = contentId!.toJson();
    }
    data['startDateTime'] = startDateTime;
    data['endDate'] = endDate;
    data['lastPositionInSec'] = lastPositionInSec;
    return data;
  }
}

class ContentId {
  Thumbnail? thumbnail;
  String? sId;
  String? title;
  String? description;
  String? contentUrl;
  String? contentType;
  String? videoType;
  String? visibility;
  String? contentCategory;

  ContentId(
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

  ContentId.fromJson(Map<String, dynamic> json) {
    thumbnail = json['thumbnail'] != null
        ? Thumbnail.fromJson(json['thumbnail'])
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

class Thumbnail {
  String? originalName;
  String? fileName;
  String? filePath;

  Thumbnail({
    this.originalName,
    this.fileName,
    this.filePath
  });

  Thumbnail.fromJson(Map<String, dynamic> json) {
    originalName = json['originalName'];
    fileName = json['fileName'];
    filePath = json['filePath'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['originalName'] = originalName;
    data['fileName'] = fileName;
    data['filePath'] = filePath;
    return data;
  }
}
