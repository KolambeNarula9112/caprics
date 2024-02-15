class CountryDetailsModels {
  String? status;
  String? message;
  List<NationalIdentifiers>? nationalIdentifiers;

  CountryDetailsModels({this.status, this.message, this.nationalIdentifiers});

  CountryDetailsModels.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['nationalIdentifiers'] != null) {
      nationalIdentifiers = <NationalIdentifiers>[];
      json['nationalIdentifiers'].forEach((v) {
        nationalIdentifiers!.add(NationalIdentifiers.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (nationalIdentifiers != null) {
      data['nationalIdentifiers'] =
          nationalIdentifiers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NationalIdentifiers {
  String? sId;
  List<Docs>? docs;

  NationalIdentifiers({this.sId, this.docs});

  NationalIdentifiers.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    if (json['docs'] != null) {
      docs = <Docs>[];
      json['docs'].forEach((v) {
        docs!.add(Docs.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = sId;
    if (docs != null) {
      data['docs'] = docs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Docs {
  String? sId;
  String? country;
  String? idType;
  bool? idNumberPresent;
  bool? idNumberMandatory;
  bool? issueDatePresent;
  bool? issueDateMandatory;
  bool? expiryDatePresent;
  bool? expiryDateMandatory;

  Docs(
      {
        this.sId,
        this.country,
        this.idType,
        this.idNumberPresent,
        this.idNumberMandatory,
        this.issueDatePresent,
        this.issueDateMandatory,
        this.expiryDatePresent,
        this.expiryDateMandatory,
      });

  Docs.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    country = json['country'];
    idType = json['idType'];
    idNumberPresent = json['idNumberPresent'];
    idNumberMandatory = json['idNumberMandatory'];
    issueDatePresent = json['issueDatePresent'];
    issueDateMandatory = json['issueDateMandatory'];
    expiryDatePresent = json['expiryDatePresent'];
    expiryDateMandatory = json['expiryDateMandatory'];
  }

  Map<String, dynamic> toJson() {
    final  data = <String, dynamic>{};
    data['_id'] = sId;
    data['country'] = country;
    data['idType'] = idType;
    data['idNumberPresent'] = idNumberPresent;
    data['idNumberMandatory'] = idNumberMandatory;
    data['issueDatePresent'] = issueDatePresent;
    data['issueDateMandatory'] = issueDateMandatory;
    data['expiryDatePresent'] = expiryDatePresent;
    data['expiryDateMandatory'] = expiryDateMandatory;
    return data;
  }
}
