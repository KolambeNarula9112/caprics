class ContentCategory{
  ContentCategory(
  {
    this.id,
    this.name,
    this.colorCode,
    this.originalName,
    this.fileName,
  });
  String? id;
  String? name;
  String? colorCode;
  String? originalName;
  String? fileName;

  ContentCategory.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    colorCode = json['colorCode'];
    originalName = json['originalName'];
    fileName = json['fileName'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['name'] = name;
    data['colorCode'] = colorCode;
    data['originalName'] = originalName;
    data['fileName'] = fileName;
    return data;
  }

}