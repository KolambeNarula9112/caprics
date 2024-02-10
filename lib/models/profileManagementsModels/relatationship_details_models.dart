class RelationShipsDetailsModels {
  String? status;
  String? message;
  List<LookupTypes>? lookupTypes;

  RelationShipsDetailsModels({
    this.status,
    this.message,
    this.lookupTypes
  });

  RelationShipsDetailsModels.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['lookupTypes'] != null) {
      lookupTypes = <LookupTypes>[];
      json['lookupTypes'].forEach((v) {
        lookupTypes!.add(LookupTypes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (lookupTypes != null) {
      data['lookupTypes'] = lookupTypes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LookupTypes {
  String? sId;
  String? typeName;
  List<LookupValues>? lookupValues;

  LookupTypes(
      {
        this.sId,
        this.typeName,
        this.lookupValues,
      });

  LookupTypes.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    typeName = json['typeName'];
    if (json['lookupValues'] != null) {
      lookupValues = <LookupValues>[];
      json['lookupValues'].forEach((v) {
        lookupValues!.add(LookupValues.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = sId;
    data['typeName'] = typeName;
    if (lookupValues != null) {
      data['lookupValues'] = lookupValues!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LookupValues {
  String? sId;
  String? code;

  LookupValues(
      {
        this.sId,
        this.code,
      });

  LookupValues.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['_id'] = sId;
    data['code'] = code;
    return data;
  }
}
