import 'package:caprics/models/mediaModels/thumbnailAndDocumentModel.dart';

class PlayListModels {
  String? status;
  List<Playlist>? playlist;

  PlayListModels({this.status, this.playlist});

  PlayListModels.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['playlist'] != null) {
      playlist = <Playlist>[];
      json['playlist'].forEach((v) {
        playlist!.add(Playlist.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['status'] = status;
    if (playlist != null) {
      data['playlist'] = playlist!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Playlist {
  String? id;
  String? userId;
  String? playlistName;
  List<Contents>? contents;
  String? visibility;

  Playlist({
    this.id,
    this.userId,
    this.playlistName,
    this.contents,
    this.visibility,
  });

  Playlist.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    userId = json['userId'];
    playlistName = json['playlistName'];
    if (json['contents'] != null) {
      contents = <Contents>[];
      json['contents'].forEach((v) {
        contents!.add(Contents.fromJson(v));
      });
    }
    visibility = json['visibility'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['userId'] = userId;
    data['playlistName'] = playlistName;
    if (contents != null) {
      data['contents'] = contents!.map((v) => v.toJson()).toList();
    }
    data['visibility'] = visibility;
    return data;
  }
}

class Contents {
  ThumbnailAndDocumentModel? thumbnail;
  String? sId;
  String? title;
  String? description;
  String? contentUrl;
  String? contentType, videoType;
  String? visibility;

  Contents(
      {
        this.thumbnail,
        this.sId,
        this.title,
        this.description,
        this.contentUrl,
        this.contentType,
        this.videoType,
        this.visibility,
      });

  Contents.fromJson(Map<String, dynamic> json) {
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
    return data;
  }
}

