class MethodologyModel {
  MethodologyModel({
    required this.name,
    required this.fileName,
    required this.id,
    required this.status,
    this.colorCode
  });
  late String name;
  late String fileName;
  late String id, status;
  String? colorCode;

  MethodologyModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    fileName = json['fileName'];
    id = json['_id'];
    status = json['status'] ?? 'inActive';
    colorCode = json['colorCode'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['name'] = name;
    data['fileName'] = fileName;
    data['_id'] = id;
    data['status'] = status;
    data['colorCode'] = colorCode;
    return data;
  }
}
