class APIPath {
  static String loginAPI = 'auth/login';
  static String registerAPI = 'auth/register';
  static String sendOTP = 'auth/send/otp';
  static String verifyOTP = 'auth/verify/otp';
  static String createNewPassword = 'auth/forgot/password';
  static String getGrades = 'school-admin/section/grades';
  static String getSubjects = 'subject/read';
  static String getBoards = 'board/read';
  static String getVersion = 'version/read';
  static String getCategories = 'school-admin/bundle/assigned/courses';
  static String getBranches = 'school-admin/branches';
  static String courseDetails = 'course/read/details';
  static String fetchDomains = 'domain/read';
  static String fetchTaxanomies = 'taxonomy/read';
  static String getContent = 'content/read/single';
  static String getCourseOverview = 'course-overview/v2/read';
  static String createStaffProgress = 'school-admin/staff-course-progress/create';
  static String getStaffProgress = 'school-admin/staff-course-progress/get';
  static String deleteStaffProgress = 'school-admin/staff-course-progress/delete';
  static String getStudentByCourse = 'school-admin/student-bundle/getStudentByCourse';
  static String updateStudentByCourseAssigned = 'school-admin/student-bundle/update';
  static String getRecentCourses = 'school-admin/track/recent/course';
  static String markSubtopicViewed = 'school-admin/track/progress/sub-topic';
  static String getCourseProgress = 'school-admin/track/progress/course';
  static String createCourse = 'course/create';
}
