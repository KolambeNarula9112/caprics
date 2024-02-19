import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/services/studentProgress/get_students_by_course.dart';
import 'package:flutter/cupertino.dart';

class StudentProgressDetailsProvider extends ChangeNotifier {
  List<Map<StudentBySectionIdModel, bool>> studentList = [];
  List<Map<StudentBySectionIdModel, bool>> get studentListGetter => studentList;


  getStudents(courseId, sectionId) async {
    studentList = [];
    await getStudentsBySectionAndCourse(sectionId, courseId).then((value) {
      // debugPrint("VALUE : $value");
      for (var element in value) {
        studentList.add({element: false});
        // if(element.studentSectionId == sectionId) {
        //
        // }
        // debugPrint(
        //     'get stud: ${element.course?.isActive}'
        // );
      }
    });
    notifyListeners();
  }

}