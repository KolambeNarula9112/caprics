// class StudentByCourseModel {
//   StudentUserId? studentUserId;
//   Course? course;
//   String? studentBranch;
//   String? studentSectionId;
//
//   StudentByCourseModel({this.studentUserId, this.course, this.studentBranch, this.studentSectionId});
//
//   StudentByCourseModel.fromJson(Map<String, dynamic> json) {
//     studentUserId = json['studentUserId'] != null
//         ? StudentUserId.fromJson(json['studentUserId'])
//         : null;
//     course = json['course'] != null ? Course.fromJson(json['course']) : null;
//     studentBranch = json['studentBranch'] != null? json['studentBranch'][0]: '';
//     studentSectionId = json['studentSection'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     if (studentUserId != null) {
//       data['studentUserId'] = studentUserId!.toJson();
//     }
//     if (course != null) {
//       data['course'] = course!.toJson();
//     }
//     return data;
//   }
// }
//
// class StudentUserId {
//   String? id;
//   String? email;
//   String? hash;
//   String? status;
//   String? fName;
//   String? lName;
//   int? mobileNumber;
//   String? usertype;
//   String? createdAt;
//   String? updatedAt;
//   String? roleId;
//   String? profilePic;
//
//   StudentUserId({this.id,
//       this.email,
//       this.hash,
//       this.status,
//       this.fName,
//       this.lName,
//       this.mobileNumber,
//       this.usertype,
//       this.createdAt,
//       this.updatedAt,
//       this.roleId,
//       this.profilePic});
//
//   StudentUserId.fromJson(Map<String, dynamic> json) {
//     id = json['_id'];
//     email = json['email'];
//     hash = json['hash'];
//     status = json['status'];
//     fName = json['fName'];
//     lName = json['lName'];
//     mobileNumber = json['mobileNumber'];
//     usertype = json['usertype'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     roleId = json['roleid'];
//     profilePic = json['profilePic'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = id;
//     data['email'] = email;
//     data['hash'] = hash;
//     data['status'] = status;
//     data['fName'] = fName;
//     data['lName'] = lName;
//     data['mobileNumber'] = mobileNumber;
//     data['usertype'] = usertype;
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['roleid'] = roleId;
//     data['profilePic'] = profilePic;
//     return data;
//   }
// }
//
// class Course {
//   String? courseId;
//   bool? isActive;
//   String? id;
//   String? assignedAt;
//   String? assignedBy;
//   String? dueDate;
//   String? teacherInstruction;
//
//
//   Course({this.courseId, this.isActive, this.id, this.assignedAt, this.assignedBy, this.dueDate, this.teacherInstruction});
//
//   Course.fromJson(Map<String, dynamic> json) {
//     courseId = json['courseId'];
//     isActive = json['isActive'];
//     id = json['_id'];
//     assignedAt = json['assignedAt'];
//     assignedBy = json['assignedBy'];
//     dueDate = json['dueDate'];
//     teacherInstruction = json['teacherInstruction'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['courseId'] = courseId;
//     data['isActive'] = isActive;
//     data['_id'] = id;
//     return data;
//   }
// }


class StudentBySectionIdModel {
  String? id, bundleId, branchId;
  Course? course;
  StudentDetailsModel? studentDetailsModel;

  StudentBySectionIdModel({this.id, this.bundleId, this.branchId, this.course, this.studentDetailsModel});

  StudentBySectionIdModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    bundleId = json['bundleId'];
    branchId = json['branchId'];
    course = json['courses'] != null? Course.fromJson(json['courses'][0]): null;
    // if (json['courses'] != null) {
    //   courses = <Course>[];
    //   json['courses'].forEach((v) {
    //     courses!.add(Course.fromJson(v));
    //   });
    // }
    studentDetailsModel = json['student'] == null? null: StudentDetailsModel.fromJson(json['student']);
  }
}

class Course {
  String? courseId;
  bool? isActive;
  String? id;
  String? assignedAt;
  String? assignedBy;
  String? dueDate;
  String? teacherInstruction;


  Course(
      {this.courseId, this.isActive, this.id, this.assignedAt, this.assignedBy, this.dueDate, this.teacherInstruction});

  Course.fromJson(Map<String, dynamic> json) {
    courseId = json['courseId'];
    isActive = json['isActive'];
    id = json['_id'];
    assignedAt = json['assignedAt'];
    assignedBy = json['assignedBy'];
    dueDate = json['dueDate'];
    teacherInstruction = json['teacherInstruction'];
  }
}


class StudentDetailsModel {
  String? id, fName, lName, gender, dob, photograph, email;

  StudentDetailsModel({this.id, this.fName, this.lName, this.gender, this.dob, this.photograph, this.email});


  StudentDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    fName = json['fName'];
    lName = json['lName'];
    gender = json['gender'];
    dob = json['dob'];
    photograph = json['photograph'];
    email = json['user']['email'];
  }
}
