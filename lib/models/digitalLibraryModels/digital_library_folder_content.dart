import 'dart:convert';

class DigitalLibraryFolderContentModel {
  List<FolderContentData>? data;

  DigitalLibraryFolderContentModel({
    this.data
  });

  DigitalLibraryFolderContentModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <FolderContentData>[];
      json['data'].forEach((v) {
        data!.add(FolderContentData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    if (data != null) {
      _data['data'] = data!.map((v) => v.toJson()).toList();
    }
    return _data;
  }
}

class FolderContentData {
  String? sId;
  String? name;
  String? image;
  FolderId? folderId;
  Class? classCat;
  String? contents;
  String? visibility;

  FolderContentData(
      {
        this.sId,
        this.name,
        this.image,
        this.folderId,
        this.classCat,
        this.contents,
        this.visibility,
      });

  FolderContentData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    image = json['image'];
    folderId = json['folderId'] != null ? FolderId.fromJson(json['folderId']) : null;
    classCat = json['class'] != null ? Class.fromJson(json['class']) : null;
    contents = jsonEncode(json['contents']);
    // if (json['contents'] != null) {
    //   contents = <Contents>[];
    //   json['contents'].forEach((v) {
    //     contents!.add(Contents.fromJson(v));
    //   });
    // }
    visibility = json['visibility'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['image'] = image;
    data['folderId'] = folderId!.toJson();
    data['class'] = classCat!.toJson();
    data['contents'] = contents;
    // if (contents != null) {
    //   data['contents'] = contents!.map((v) => v.toJson()).toList();
    // }
    data['visibility'] = visibility;
    return data;
  }
}

class FolderId {
  FolderId({
    this.name,
    this.id,
  });
  String? name;
  String? id;

  FolderId.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['name'] = name;
    _data['_id'] = id;
    return _data;
  }
}
class Class {
  Class({
   // this.name,
    this.id,
  });
  // String? name;
  String? id;

  Class.fromJson(Map<String, dynamic> json) {
   // name = json['name'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
 //   _data['name'] = name;
    _data['_id'] = id;
    return _data;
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

  Contents({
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
