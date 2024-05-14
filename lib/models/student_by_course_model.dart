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
    if(json['user'] != null) {
      email = json['user']['email'];
    }
  }
}
