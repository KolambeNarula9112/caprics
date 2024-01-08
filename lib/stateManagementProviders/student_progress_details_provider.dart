import 'package:caprics/models/student_by_course_model.dart';
import 'package:caprics/services/nurtureLab/assignedCourses/studentProgress/get_students_by_course.dart';
import 'package:flutter/cupertino.dart';

class StudentProgressDetailsProvider extends ChangeNotifier {
  List<Map<StudentByCourseModel, bool>> studentList = [];
  List<Map<StudentByCourseModel, bool>> get studentListGetter => studentList;


  getStudents(courseId, gradeId) async {
    studentList = [];
    await getStudentsByCourse(courseId).then((value) {
      // print("VALUE : $value");
      for (var element in value) {
        if(element.studentSectionId == gradeId) {
          studentList.add({element: false});
        }
        // debugPrint(
        //     'get stud: ${element.course?.isActive}'
        // );
      }
    });
    notifyListeners();
  }

}