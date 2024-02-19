class EmployeeDetailsModels {
  EmployeeDetailsModels({
    this.status,
    this.message,
    this.staff,
  });
  String? status;
  String? message;
  Staff? staff;

  EmployeeDetailsModels.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    staff = json['staff'] != null ? Staff.fromJson(json['staff']) : null;
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['status'] = status;
    _data['message'] = message;
    if (this.staff != null) {
      _data['staff'] = staff!.toJson();
    }
    return _data;
  }
}

class Staff {
  Staff({
    this.probationPeriod,
    this.id,
    this.aboutMe,
    this.userId,
    this.salutation,
    this.branchId,
    this.doj,
    this.status,
    this.departmentId,
    this.designationId,
    this.title,
    this.employmentGradeId,
    this.yearsOfExperience,
    this.employmentType,
    this.employeeStatus,
    this.manager,
    this.dob,
    this.contractStartDate,
    this.contractLastDate,
    this.gender,
    this.skills,
    this.bloodGroup,
    this.nationality,
    this.maritalStatus,
    this.noOfChildren,
    this.nationalIdentifiers,
    this.homePhone,
    this.address,
    this.createdBy,
    this.emergencyContacts,
    this.qualification,
    this.publication,
    this.volunteerExperience,
    this.experience,
    this.documents,
    this.createdAt,
    this.updatedAt,
    this.V,
  });
  String? probationPeriod;
  String? id;
  String? aboutMe;
  UserId? userId;
  Salutation? salutation;
  BranchId? branchId;
  String? doj;
  String? status;
  DepartmentId? departmentId;
  DesignationId? designationId;
  String? title;
  EmploymentGradeId? employmentGradeId;
  String? yearsOfExperience;
  EmploymentType? employmentType;
  EmployeeStatus? employeeStatus;
  List<Manager>? manager;
  String? dob;
  String? contractStartDate;
  String? contractLastDate;
  Gender? gender;
  List<Skills>? skills;
  List<Certificate>? certificate;
  List<Honours>? honours;
  BloodGroup? bloodGroup;
  Nationality? nationality;
  MaritalStatus? maritalStatus;
  int? noOfChildren;
  List<NationalIdentifiers>? nationalIdentifiers;
  int? homePhone;
  List<Address>? address;
  String? createdBy;
  List<EmergencyContacts>? emergencyContacts;
  List<Qualification>? qualification;
  List<Publication>? publication;
   List<VolunteerExperience>? volunteerExperience;

  List<Experience>? experience;
  List<Documents>? documents;
  String? createdAt;
  String? updatedAt;
  int? V;

  Staff.fromJson(Map<String, dynamic> json) {
    probationPeriod = json['probationPeriod'];
    id = json['_id'];
    aboutMe = json['aboutMe'];
    userId = json['userId'] != null ? UserId.fromJson(json['userId']) : null;
    salutation = json['salutation'] != null
        ? Salutation.fromJson(json['salutation'])
        : null;
    branchId =
        json['branchId'] != null ? BranchId.fromJson(json['branchId']) : null;
    doj = json['doj'];
    status = json['status'];
    departmentId = json['departmentId'] != null
        ? DepartmentId.fromJson(json['departmentId'])
        : null;
    designationId = json['designationId'] != null
        ? DesignationId.fromJson(json['designationId'])
        : null;
    title = json['title'];
    employmentGradeId = json['employmentGradeId'] != null
        ? EmploymentGradeId.fromJson(json['employmentGradeId'])
        : null;
    yearsOfExperience = json['yearsOfExperience'];
    employmentType = json['employmentType'] != null
        ? EmploymentType.fromJson(json['employmentType'])
        : null;
    employeeStatus = json['employeeStatus'] != null
        ? EmployeeStatus.fromJson(json['employeeStatus'])
        : null;
    if (json['manager'] != null) {
      manager = <Manager>[];
      json['manager'].forEach((v) {
        manager!.add(Manager.fromJson(v));
      });
    }
    dob = json['dob'];
    contractStartDate = json['contractStartDate'];
    contractLastDate = json['contractLastDate'];
    gender = json['gender'] != null ? Gender.fromJson(json['gender']) : null;
    if (json['skills'] != null) {
      skills = <Skills>[];
      json['skills'].forEach((v) {
        skills!.add(Skills.fromJson(v));
      });
    }
    if (json['certificate'] != null) {
      certificate = <Certificate>[];
      json['certificate'].forEach((v) {
        certificate!.add(Certificate.fromJson(v));
      });
    }
    if (json['honours'] != null) {
      honours = <Honours>[];
      json['honours'].forEach((v) {
        honours!.add(Honours.fromJson(v));
      });
    }
    bloodGroup = json['bloodGroup'] != null
        ? BloodGroup.fromJson(json['bloodGroup'])
        : null;
    nationality = json['nationality'] != null
        ? Nationality.fromJson(json['nationality'])
        : null;
    maritalStatus = json['maritalStatus'] != null
        ? MaritalStatus.fromJson(json['maritalStatus'])
        : null;
    noOfChildren = json['noOfChildren'];
    if (json['nationalIdentifiers'] != null) {
      nationalIdentifiers = <NationalIdentifiers>[];
      json['nationalIdentifiers'].forEach((v) {
        nationalIdentifiers!.add(NationalIdentifiers.fromJson(v));
      });
    }
    homePhone = json['homePhone'];
    if (json['address'] != null) {
      address = <Address>[];
      json['address'].forEach((v) {
        address!.add(Address.fromJson(v));
      });
    }
    createdBy = json['createdBy'];
    if (json['emergencyContacts'] != null) {
      emergencyContacts = <EmergencyContacts>[];
      json['emergencyContacts'].forEach((v) {
        emergencyContacts!.add(EmergencyContacts.fromJson(v));
      });
    }
    if (json['qualification'] != null) {
      qualification = <Qualification>[];
      json['qualification'].forEach((v) {
        qualification!.add(Qualification.fromJson(v));
      });
    }
    if (json['experience'] != null) {
      experience = <Experience>[];
      json['experience'].forEach((v) {
        experience!.add(Experience.fromJson(v));
      });
    }
    if (json['publication'] != null) {
      publication = <Publication>[];
      json['publication'].forEach((v) {
        publication!.add(Publication.fromJson(v));
      });
    }
     if (json['volunteerExperience'] != null) {
      volunteerExperience = <VolunteerExperience>[];
      json['volunteerExperience'].forEach((v) {
        volunteerExperience!.add(VolunteerExperience.fromJson(v));
      });
    }
    if (json['documents'] != null) {
      documents = <Documents>[];
      json['documents'].forEach((v) {
        documents!.add(Documents.fromJson(v));
      });
    }
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    V = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['probationPeriod'] = probationPeriod;
    _data['_id'] = id;
    _data['aboutMe'] = aboutMe;
    _data['userId'] = userId!.toJson();
    _data['salutation'] = salutation!.toJson();
    _data['branchId'] = branchId!.toJson();
    _data['doj'] = doj;
    _data['status'] = status;
    _data['departmentId'] = departmentId!.toJson();
    _data['designationId'] = designationId!.toJson();
    _data['title'] = title;
    _data['employmentGradeId'] = employmentGradeId;
    _data['yearsOfExperience'] = yearsOfExperience;
    _data['employmentType'] = employmentType!.toJson();
    _data['employeeStatus'] = employeeStatus!.toJson();
    _data['manager'] = manager!.map((e) => e.toJson()).toList();
    _data['dob'] = dob;
    _data['contractStartDate'] = contractStartDate;
    _data['contractLastDate'] = contractLastDate;
    _data['gender'] = gender!.toJson();
    _data['skills'] = skills!.map((e) => e.toJson()).toList();
    _data['certificate'] = certificate!.map((e) => e.toJson()).toList();
    _data['honours'] = honours!.map((e) => e.toJson()).toList();
    _data['bloodGroup'] = bloodGroup!.toJson();
    _data['nationality'] = nationality!.toJson();
    _data['maritalStatus'] = maritalStatus;
    _data['noOfChildren'] = noOfChildren;
    _data['nationalIdentifiers'] = nationalIdentifiers!.map((e) => e.toJson()).toList();
    _data['homePhone'] = homePhone;
    _data['address'] = address!.map((e) => e.toJson()).toList();
    _data['createdBy'] = createdBy;
    _data['emergencyContacts'] = emergencyContacts;
    _data['qualification'] = qualification;
    _data['experience'] = experience;
    _data['documents'] = documents;
    _data['createdAt'] = createdAt;
    _data['updatedAt'] = updatedAt;
    _data['__v'] = V;
    return _data;
  }
}

class Publication {
  Publication({
    this.title,
    this.publisher,
    this.publishDate,
    this.author,
    this.desc,
    this.id
  
  });
  String? title;
String ? publisher;

  String? publishDate;
  String? author;
  String? score;
  String? id;
  String? desc;
  bool? isCurrent;

  Publication.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    publisher = json['publisher'];

    publishDate = json['publishDate'];
    author = json['author'];
    score = json['score'];
    id = json['_id'];
    desc = json['desc'];
    isCurrent = json['isCurrent'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['title'] = title;
    _data['publisher'] = publisher;
    _data['publishDate'] = publishDate;
    _data['author'] = author;
    _data['score'] = score;
    _data['_id'] =id;
    _data['desc'] =desc;
    _data['isCurrent'] = isCurrent;
    return _data;
  }
}
class VolunteerExperience {
  VolunteerExperience({
    this.organization,
    this.role,
    this.startDate,
    this.endDate,
    this.desc,
    this.id, EmployeeDetailsModels? employeeDetailsModels
  
  });
  String? organization;
String ? role;

  String? startDate;
  String? endDate;
  String? score;
  String? id;
  String? desc;
  bool? isCurrent;

  VolunteerExperience.fromJson(Map<String, dynamic> json) {
    organization = json['organization'];
    role = json['role'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    score = json['score'];
    id = json['_id'];
    desc = json['desc'];
    isCurrent = json['isCurrent'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['organization'] = organization;
    _data['role'] = role;
    _data['startDate'] = startDate;
    _data['endDate'] = endDate;
    _data['score'] = score;
    _data['_id'] =id;
    _data['desc'] =desc;
    _data['isCurrent'] = isCurrent;
    return _data;
  }
}

class UserId {
  UserId({
    this.id,
    this.email,
    this.status,
    this.fName,
    this.lName,
    this.profilePic,
    this.mobileNumber,
    this.usertype,
  });
  String? id;
  String? email;
  String? status;
  String? fName;
  String? lName;
  String? profilePic;
  int? mobileNumber;
  String? usertype;

  UserId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    email = json['email'];
    status = json['status'];
    fName = json['fName'];
    lName = json['lName'];
    profilePic = json['profilePic'];
    mobileNumber = json['mobileNumber'];
    usertype = json['usertype'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['_id'] = id;
    _data['email'] = email;
    _data['status'] = status;
    _data['fName'] = fName;
    _data['lName'] = lName;
    _data['profilePic'] = profilePic;
    _data['mobileNumber'] = mobileNumber;
    _data['usertype'] = usertype;
    return _data;
  }
}

class Salutation {
  Salutation({
    this.code,
    this.id,
  });
  String? code;
  String? id;

  Salutation.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    _data['_id'] = id;
    return _data;
  }
}

class BranchId {
  BranchId({
    this.branchAddress,
    this.id,
    this.name,
    this.status,
    this.isPrimary,
  });
  BranchAddress? branchAddress;
  String? id;
  String? name;
  String? status;
  bool? isPrimary;

  BranchId.fromJson(Map<String, dynamic> json) {
    branchAddress = json['address'] != null
        ? BranchAddress.fromJson(json['address'])
        : null;
    id = json['_id'];
    name = json['name'];
    status = json['status'];
    isPrimary = json['isPrimary'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['address'] = branchAddress!.toJson();
    _data['_id'] = id;
    _data['name'] = name;
    _data['status'] = status;
    _data['isPrimary'] = isPrimary;
    return _data;
  }
}

class BranchAddress {
  BranchAddress({
    this.location,
    this.pinCode,
    this.city,
    this.state,
  });
  String? location;
  int? pinCode;
  String? city;
  String? state;

  BranchAddress.fromJson(Map<String, dynamic> json) {
    location = json['location'];
    pinCode = json['pinCode'];
    city = json['city'];
    state = json['state'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['location'] = location;
    _data['pinCode'] = pinCode;
    _data['city'] = city;
    _data['state'] = state;
    return _data;
  }
}

class DepartmentId {
  DepartmentId({
    this.id,
    this.departmentName,
    this.branch,
    this.status,
    this.departmentHead,
    this.departmentType,
    this.workEndTime,
    this.workStartTime,
  });
  String? id;
  String? departmentName;
  List<String>? branch;
  String? status;
  String? departmentHead;
  String? departmentType;
  String? workEndTime;
  String? workStartTime;

  DepartmentId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    departmentName = json['departmentName'];
    branch = json['branch'].cast<String>();
    status = json['status'];
    departmentHead = json['departmentHead'];
    departmentType = json['departmentType'];
    workEndTime = json['workEndTime'];
    workStartTime = json['workStartTime'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['_id'] = id;
    _data['departmentName'] = departmentName;
    _data['branch'] = branch;
    _data['status'] = status;
    _data['departmentHead'] = departmentHead;
    _data['departmentType'] = departmentType;
    _data['workEndTime'] = workEndTime;
    _data['workStartTime'] = workStartTime;
    return _data;
  }
}

class DesignationId {
  DesignationId({
    this.id,
    this.name,
    this.status,
    this.customJobTitle,
    this.departmentId,
    this.legislativeInfo,
  });
  String? id;
  String? name;
  String? status;
  String? customJobTitle;
  List<String>? departmentId;
  List<LegislativeInfo>? legislativeInfo;

  DesignationId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    status = json['status'];
    customJobTitle = json['customJobTitle'];
    departmentId = json['departmentId'].cast<String>();
    if (json['legislativeInfo'] != null) {
      legislativeInfo = <LegislativeInfo>[];
      json['legislativeInfo'].forEach((v) {
        legislativeInfo!.add(LegislativeInfo.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['_id'] = id;
    _data['name'] = name;
    _data['status'] = status;
    _data['customJobTitle'] = customJobTitle;
    _data['departmentId'] = departmentId;
    if (legislativeInfo != null) {
      _data['legislativeInfo'] =
          this.legislativeInfo!.map((v) => v.toJson()).toList();
    }
    return _data;
  }
}

class LegislativeInfo {
  LegislativeInfo({
    this.fieldId,
    this.fieldValue,
    this.id,
  });
  int? fieldId;
  String? fieldValue;
  String? id;

  LegislativeInfo.fromJson(Map<String, dynamic> json) {
    fieldId = json['fieldId'];
    fieldValue = json['fieldValue'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['fieldId'] = fieldId;
    _data['fieldValue'] = fieldValue;
    _data['_id'] = id;
    return _data;
  }
}

class EmploymentGradeId {
  EmploymentGradeId({
    this.code,
  });
  String? code;

  EmploymentGradeId.fromJson(Map<String, dynamic> json) {
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    return _data;
  }
}

class EmploymentType {
  EmploymentType({
    this.id,
    this.code,
    this.status,
  });
  String? id;
  String? code;
  String? status;

  EmploymentType.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    code = json['code'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['_id'] = id;
    _data['code'] = code;
    _data['status'] = status;
    return _data;
  }
}

class EmployeeStatus {
  EmployeeStatus({
    this.id,
    this.code,
    this.status,
  });
  String? id;
  String? code;
  String? status;

  EmployeeStatus.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    code = json['code'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['_id'] = id;
    _data['code'] = code;
    _data['status'] = status;
    return _data;
  }
}

class Manager {
  Manager({
    this.manager,
    this.managerType,
  });
  String? manager;
  ManagerType? managerType;

  Manager.fromJson(Map<String, dynamic> json) {
    manager = json['manager'];
    managerType = json['managerType'] != null
        ? ManagerType.fromJson(json['managerType'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['manager'] = manager;
    _data['managerType'] = managerType;
    return _data;
  }
}

class ManagerType {
  ManagerType({
    this.code,
  });
  String? code;

  ManagerType.fromJson(Map<String, dynamic> json) {
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    return _data;
  }
}

class Gender {
  Gender({
    this.code,
    this.id,
  });
  String? code;
  String? id;

  Gender.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    _data['_id'] = id;
    return _data;
  }
}

class BloodGroup {
  BloodGroup({
    this.code,
    this.id,
  });
  String? code;
  String? id;

  BloodGroup.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    _data['_id'] = id;
    return _data;
  }
}

class Skills {
  Skills({
    this.skillText,
    this.id,
  });
  String? skillText;
  String? id;

  Skills.fromJson(Map<String, dynamic> json) {
    skillText = json['skillText'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['skillText'] = skillText;
    _data['_id'] = id;
    return _data;
  }
}
class Certificate {
  Certificate({
    this.name,
    this.organization,
    this.year,
    this.url,
    this.doc,
    this.id,
  });
  String? name;
  String? organization;
  String? year;
  String? url;
  String? doc;
  String? id;

  Certificate.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    organization = json['organization'];
    year = json['year'];
    url = json['url'];
    doc = json['doc'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['name'] = name;
    _data['organization'] = organization;
    _data['year'] = year;
    _data['url'] = url;
    _data['doc'] = doc;
    _data['_id'] = id;
    return _data;
  }
}
class Honours {
  Honours({
    this.title,
    this.desc,
    this.doc,
    this.issuer,
    this.issueDate,
    this.id,
  });
  String? title;
  String? desc;
  List<Doc>? doc;
  String? issuer;
  String? issueDate;
  String? id;

  Honours.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    desc = json['desc'];
    if (json['doc'] != null) {
      doc = <Doc>[];
      json['doc'].forEach((v) {
        doc!.add(Doc.fromJson(v));
      });
    }
    issuer = json['issuer'];
    issueDate = json['issueDate'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['title'] = title;
    _data['desc'] = desc;
    _data['doc'] = doc!.map((e) => e.toJson()).toList();
    _data['issuer'] = issuer;
    _data['issueDate'] = issueDate;
    _data['_id'] = id;
    return _data;
  }
}
class Doc {
  Doc({
    this.pic,
    this.id,
  });
  String? pic;
  String? id;

  Doc.fromJson(Map<String, dynamic> json) {
    pic = json['pic'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['pic'] = pic;
    _data['_id'] = id;
    return _data;
  }
}

class Nationality {
  Nationality({
    this.code,
    this.id,
  });
  String? code;
  String? id;

  Nationality.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    _data['_id'] = id;

    return _data;
  }
}

class MaritalStatus {
  MaritalStatus({
    this.code,
    this.id,
  });
  String? code;
  String? id;

  MaritalStatus.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    _data['_id'] = id;
    return _data;
  }
}

class NationalIdentifiers {
  NationalIdentifiers({
    this.country,
    this.idType,
    this.idNumber,
    this.issueDate,
    this.expiryDate,
    this.id,
  });
  String? country;
  String? idType;
  String? idNumber;
  String? issueDate;
  String? expiryDate;
  String? id;

  NationalIdentifiers.fromJson(Map<String, dynamic> json) {
    country = json['country'];
    idType = json['idType'];
    idNumber = json['idNumber'];
    issueDate = json['issueDate'];
    expiryDate = json['expiryDate'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['country'] = country;
    _data['idType'] = idType;
    _data['idNumber'] = idNumber;
    _data['issueDate'] = issueDate;
    _data['expiryDate'] = expiryDate;
    _data['_id'] = id;
    return _data;
  }
}

class EmergencyContacts {
  EmergencyContacts({
    this.salutation,
    this.fName,
    this.lName,
    this.occupation,
    this.countryCode,
    this.mobileNo,
    this.profilePic,
    this.email,
    this.id,
    this.makePrimary,
    this.relation,
  });
  Salutation? salutation;
  String? fName;
  String? lName;
  String? occupation;
  String? countryCode;
  String? mobileNo;
  String? profilePic;
  String? email;
  String? id;
  String? makePrimary;
  Relation? relation;

  EmergencyContacts.fromJson(Map<String, dynamic> json) {
    salutation = json['salutation'] != null
        ? Salutation.fromJson(json['salutation'])
        : null;
    fName = json['fName'];
    lName = json['lName'];
    occupation = json['occupation'];
    countryCode = json['countryCode'];
    mobileNo = json['mobileNo'];
    profilePic = json['profilePic'];
    email = json['email'];
    id = json['_id'];
    makePrimary = json['makePrimary'];
    relation =
        json['relation'] != null ? Relation.fromJson(json['relation']) : null;
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['salutation'] = salutation!.toJson();
    _data['fName'] = fName;
    _data['lName'] = lName;
    _data['occupation'] = occupation;
    _data['countryCode'] = countryCode;
    _data['mobileNo'] = mobileNo;
    _data['profilePic'] = profilePic;
    _data['email'] = email;
    _data['_id'] = id;
    _data['makePrimary'] = makePrimary;
    _data['relation'] = relation;
    return _data;
  }
}

class Relation {
  Relation({
    this.code,
    this.id,
  });
  String? code;
  String? id;

  Relation.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    _data['_id'] = id;
    return _data;
  }
}

class Qualification {
  Qualification({
    this.school,
    this.degree,
    this.fieldOfStudy,
    this.startDate,
    this.endDate,
    this.score,
    this.id,
    this.isCurrent,
  });
  String? school;
  Degree? degree;
  String? fieldOfStudy;
  String? startDate;
  String? endDate;
  String? score;
  String? id;
  bool? isCurrent;

  Qualification.fromJson(Map<String, dynamic> json) {
    school = json['school'];
    degree = json['degree'] != null ? Degree.fromJson(json['degree']) : null;
    fieldOfStudy = json['fieldOfStudy'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    score = json['score'];
    id = json['_id'];
    isCurrent = json['isCurrent'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['school'] = school;
    _data['degree'] = degree!.toJson();
    _data['fieldOfStudy'] = fieldOfStudy;
    _data['startDate'] = startDate;
    _data['endDate'] = endDate;
    _data['score'] = score;
    _data['_id'] = id;
    _data['isCurrent'] = isCurrent;
    return _data;
  }
}

class Degree {
  Degree({
    this.code,
    this.id,
  });
  String? code;
  String? id;

  Degree.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    _data['_id'] = id;
    return _data;
  }
}

class Experience {
  Experience({
    this.title,
    this.employmentType,
    this.employerName,
    this.location,
    this.startDate,
    this.id,
    this.endDate,
  });
  String? title;
  String? employmentType;
  String? employerName;
  String? location;
  String? startDate;
  String? id;
  String? endDate;

  Experience.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    employmentType = json['employmentType'];
    employerName = json['employerName'];
    location = json['location'];
    startDate = json['startDate'];
    id = json['_id'];
    endDate = json['endDate'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['title'] = title;
    _data['employmentType'] = employmentType;
    _data['employerName'] = employerName;
    _data['location'] = location;
    _data['startDate'] = startDate;
    _data['_id'] = id;
    _data['endDate'] = endDate;
    return _data;
  }
}

class Documents {
  Documents({
    this.type,
    this.documentName,
    this.fromDate,
    this.toDate,
    this.issuedDate,
    this.documentNumber,
    this.issueCountry,
    this.issueLocation,
    this.issueAuthority,
    this.issueComments,
  });
  String? type;
  String? documentName;
  String? fromDate;
  String? toDate;
  String? issuedDate;
  String? documentNumber;
  String? issueCountry;
  String? issueLocation;
  String? issueAuthority;
  String? issueComments;

  Documents.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    documentName = json['documentName'];
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    issuedDate = json['issuedDate'];
    documentNumber = json['documentNumber'];
    issueCountry = json['issueCountry'];
    issueLocation = json['issueLocation'];
    issueAuthority = json['issueAuthority'];
    issueComments = json['issueComments'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['type'] = type;
    _data['documentName'] = documentName;
    _data['fromDate'] = fromDate;
    _data['toDate'] = toDate;
    _data['issuedDate'] = issuedDate;
    _data['documentNumber'] = documentNumber;
    _data['issueCountry'] = issueCountry;
    _data['issueLocation'] = issueLocation;
    _data['issueAuthority'] = issueAuthority;
    _data['issueComments'] = issueComments;

    return _data;
  }
}

class Address {
  Address({
    this.addressType,
    this.country,
    this.zipCode,
    this.state,
    this.city,
    this.area,
    this.street1,
    this.street2,
    this.id,
  });
  AddressType? addressType;
  String? country;
  int? zipCode;
  String? state;
  String? city;
  String? area;
  String? street1;
  String? street2;
  String? id;

  Address.fromJson(Map<String, dynamic> json) {
    addressType = json['addressType'] != null
        ? AddressType.fromJson(json['addressType'])
        : null;
    country = json['country'];
    zipCode = json['zipCode'];
    state = json['state'];
    city = json['city'];
    area = json['area'];
    street1 = json['street1'];
    street2 = json['street2'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['addressType'] = addressType!.toJson();
    _data['country'] = country;
    _data['zipCode'] = zipCode;
    _data['state'] = state;
    _data['city'] = city;
    _data['area'] = area;
    _data['street1'] = street1;
    _data['street2'] = street2;
    _data['_id'] = id;
    return _data;
  }
}

class AddressType {
  AddressType({
    this.code,
    this.id,
  });
  String? code;
  String? id;

  AddressType.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    id = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['code'] = code;
    _data['_id'] = id;
    return _data;
  }
}
