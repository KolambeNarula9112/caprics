import 'dart:ui';

import 'package:caprics/models/flashcard_models.dart';

class SectionModel {
  SectionModel({
    required this.subject,
    // required this.teacherId,
    required this.id,
    required this.sectionName,
  });
  Subject? subject;
  // late final TeacherId teacherId;
  late final String id;
  late final String sectionName;

  SectionModel.fromJson(Map<String, dynamic> json) {
    if((json['subjectId']!=null)) {
      subject =  Subject.fromJson(json['subjectId']);
    }
    // teacherId = TeacherId.fromJson(json['teacherId']);
    id = json['id'];
    sectionName = json['sectionName'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['subjectId'] = subject?.toJson();
    // data['teacherId'] = teacherId.toJson();
    data['id'] = id;
    data['sectionName'] = sectionName;
    return data;
  }
}

class Subject {
  Subject({
    required this.id,
    required this.subjectId,
    required this.name,
    required this.branchId,
    required this.subjectCode,
    required this.colorCode,
    required this.status,
  });
  late final String id;
  late final String subjectId;
  late final String branchId;
  late final String name;
  late final String subjectCode;
  late final String colorCode;
  late final String status;

  Subject.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    subjectId = json['subjectId'] ?? '';
    name = json['subjectName'];
    branchId = json['branchId'] ?? '';
    subjectCode = json['subjectCode'];
    colorCode = json['colorCode'] ?? '';
    status = json['status'];
  }

  Color? get color {
    return getColor(colorCode);
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['classId'] = subjectId;
    data['name'] = name;
    data['branchId'] = branchId;
    data['subjectCode'] = subjectCode;
    data['colorCode'] = colorCode;
    data['status'] = status;
    return data;
  }
}

class TeacherId {
  TeacherId({
    required this.id,
    required this.staffNo,
    required this.fName,
    required this.dob,
    required this.gender,
    required this.branch,
    required this.designation,
    required this.employmentType,
    required this.employmentGrade,
    required this.probationPeriodUnit,
    required this.manager,
    required this.employeeStatus,
    required this.userId,
    required this.maritalStatus,
    required this.bloodGroup,
    required this.phoneNumber,
    required this.addressLine1,
    required this.addressLine2,
    required this.zipCode,
    required this.emergencyContactNumber,
    required this.qualification,
    required this.previousExperience,
    required this.payFrequency,
    required this.deductions,
    required this.createdAt,
    required this.createdBy,
    required this.V,
  });
  late final String id;
  late final String staffNo;
  late final String fName;
  late final String dob;
  late final String gender;
  late final List<String> branch;
  late final String designation;
  late final String employmentType;
  late final String employmentGrade;
  late final String probationPeriodUnit;
  late final List<dynamic> manager;
  late final String employeeStatus;
  late final String userId;
  late final String maritalStatus;
  late final String bloodGroup;
  late final int phoneNumber;
  late final String addressLine1;
  late final String addressLine2;
  late final int zipCode;
  late final int emergencyContactNumber;
  late final List<dynamic> qualification;
  late final List<dynamic> previousExperience;
  late final String payFrequency;
  late final String deductions;
  late final String createdAt;
  late final String createdBy;
  late final int V;

  TeacherId.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    staffNo = json['staffNo'];
    fName = json['fName'];
    dob = json['dob'];
    gender = json['gender'];
    branch = List.castFrom<dynamic, String>(json['branch']);
    designation = json['designation'];
    employmentType = json['employmentType'];
    employmentGrade = json['employmentGrade'];
    probationPeriodUnit = json['probationPeriodUnit'];
    manager = List.castFrom<dynamic, dynamic>(json['manager']);
    employeeStatus = json['employeeStatus'];
    userId = json['userId'];
    maritalStatus = json['maritalStatus'];
    bloodGroup = json['bloodGroup'];
    phoneNumber = json['phoneNumber'];
    addressLine1 = json['addressLine1'];
    addressLine2 = json['addressLine2'];
    zipCode = json['zipCode'];
    emergencyContactNumber = json['emergencyContactNumber'];
    qualification = List.castFrom<dynamic, dynamic>(json['qualification']);
    previousExperience =
        List.castFrom<dynamic, dynamic>(json['previousExperience']);
    payFrequency = json['payFrequency'];
    deductions = json['deductions'];
    createdAt = json['createdAt'];
    createdBy = json['createdBy'];
    V = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['_id'] = id;
    data['staffNo'] = staffNo;
    data['fName'] = fName;
    data['dob'] = dob;
    data['gender'] = gender;
    data['branch'] = branch;
    data['designation'] = designation;
    data['employmentType'] = employmentType;
    data['employmentGrade'] = employmentGrade;
    data['probationPeriodUnit'] = probationPeriodUnit;
    data['manager'] = manager;
    data['employeeStatus'] = employeeStatus;
    data['userId'] = userId;
    data['maritalStatus'] = maritalStatus;
    data['bloodGroup'] = bloodGroup;
    data['phoneNumber'] = phoneNumber;
    data['addressLine1'] = addressLine1;
    data['addressLine2'] = addressLine2;
    data['zipCode'] = zipCode;
    data['emergencyContactNumber'] = emergencyContactNumber;
    data['qualification'] = qualification;
    data['previousExperience'] = previousExperience;
    data['payFrequency'] = payFrequency;
    data['deductions'] = deductions;
    data['createdAt'] = createdAt;
    data['createdBy'] = createdBy;
    data['__v'] = V;
    return data;
  }
}
