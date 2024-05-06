class MethodologyModel {
  MethodologyModel({
    required this.name,
    required this.fileName,
    required this.id,
    this.colorCode
  });
  late String name;
  late String fileName;
  late String id;
  String? colorCode;

  MethodologyModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    fileName = json['fileName'];
    id = json['_id'];
    colorCode = json['colorCode'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['fileName'] = fileName;
    data['_id'] = id;
    data['colorCode'] = colorCode;
    return data;
  }
}
