import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_students_by_course.dart';
import 'package:flutter/cupertino.dart';

class StudentProgressDetailsModel extends ChangeNotifier {
  List<Map<StudentByCourseModel, bool>> studentList = [];
  List<Map<StudentByCourseModel, bool>> get studentListGetter => studentList;

  // StudentProgressDetailsModel([courseId]) {
  //   if(courseId != null){
  //     getStudents(courseId);
  //   }
  // }

  getStudents(courseId) async {
    studentList = [];
    await getStudentsByCourse(courseId).then((value) {
      for (var element in value) {
        studentList.add({element: false});
      }
    });
    debugPrint(
      'get stud: $studentList'
    );
    notifyListeners();
  }

}