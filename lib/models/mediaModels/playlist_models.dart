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
  String? sId;
  String? userId;
  String? playlistName;
  List<Contents>? contents;
  String? visibility;

  Playlist(
      {
        this.sId,
        this.userId,
        this.playlistName,
        this.contents,
        this.visibility,
      });

  Playlist.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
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
    data['_id'] = sId;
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
  Thumbnail? thumbnail;
  String? sId;
  String? title;
  String? description;
  String? contentUrl;
  String? contentType;
  String? visibility;

  Contents(
      {
        this.thumbnail,
        this.sId,
        this.title,
        this.description,
        this.contentUrl,
        this.contentType,
        this.visibility,
      });

  Contents.fromJson(Map<String, dynamic> json) {
    thumbnail = json['thumbnail'] != null
        ? Thumbnail.fromJson(json['thumbnail'])
        : null;
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    contentUrl = json['contentUrl'];
    contentType = json['contentType'];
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
    data['visibility'] = visibility;
    return data;
  }
}

class Thumbnail {
  String? originalName;
  String? fileName;
  String? filePath;

  Thumbnail({this.originalName, this.fileName, this.filePath});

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
