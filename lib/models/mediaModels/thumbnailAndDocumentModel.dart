class ThumbnailAndDocumentModel {
  String? originalName;
  String? fileName;
  // String? filePath;

  ThumbnailAndDocumentModel({this.originalName, this.fileName/*, this.filePath*/});

  ThumbnailAndDocumentModel.fromJson(Map<String, dynamic> json) {
    originalName = json['originalName'];
    fileName = json['fileName'];
    // filePath = json['filePath'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['originalName'] = originalName;
    data['fileName'] = fileName;
    // data['filePath'] = filePath;
    return data;
  }
}