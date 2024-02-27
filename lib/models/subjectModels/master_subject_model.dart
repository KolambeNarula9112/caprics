class MasterSubjectModel {
  String? id;
  String? classId;
  String? name;
  String? subjectCode;
  String? colorCode;
  String? status;
  String? createdAt;
  String? createdByName;
  CreatedBy? createdBy;
  int? v;
  String? courseCategoryId;

  MasterSubjectModel({
    this.id,
    this.classId,
    this.name,
    this.subjectCode,
    this.colorCode,
    this.status,
    this.createdAt,
    this.createdByName,
    this.createdBy,
    this.v,
    this.courseCategoryId
  });

  MasterSubjectModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    classId = json['classId'];
    name = json['name'];
    subjectCode = json['subjectCode'];
    colorCode = json['colorCode'];
    status = json['status'];
    createdAt = json['createdAt'];
    createdByName = json['createdByName'];
    createdBy = json['createdBy'] != null
        ? CreatedBy.fromJson(json['createdBy'])
        : null;
    v = json['__v'];
    courseCategoryId = json['courseCategoryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['classId'] = classId;
    data['name'] = name;
    data['subjectCode'] = subjectCode;
    data['colorCode'] = colorCode;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['createdByName'] = createdByName;
    if (createdBy != null) {
      data['createdBy'] = createdBy!.toJson();
    }
    data['__v'] = v;
    data['courseCategoryId'] = courseCategoryId;
    return data;
  }
}

class CreatedBy {
  String? id;
  String? email;
  String? hash;
  String? status;
  String? fName;
  String? lName;
  int? mobileNumber;
  String? usertype;
  String? createdAt;
  String? updatedAt;
  String? roleId;
  String? profilePic;

  CreatedBy({
    this.id,
    this.email,
    this.hash,
    this.status,
    this.fName,
    this.lName,
    this.mobileNumber,
    this.usertype,
    this.createdAt,
    this.updatedAt,
    this.roleId,
    this.profilePic
  });

  CreatedBy.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    email = json['email'];
    hash = json['hash'];
    status = json['status'];
    fName = json['fName'];
    lName = json['lName'];
    mobileNumber = json['mobileNumber'];
    usertype = json['usertype'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    roleId = json['roleid'];
    profilePic = json['profilePic'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = id;
    data['email'] = email;
    data['hash'] = hash;
    data['status'] = status;
    data['fName'] = fName;
    data['lName'] = lName;
    data['mobileNumber'] = mobileNumber;
    data['usertype'] = usertype;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['roleid'] = roleId;
    data['profilePic'] = profilePic;
    return data;
  }
}
