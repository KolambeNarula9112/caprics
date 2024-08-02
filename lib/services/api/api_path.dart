class APIPath {

  /// AUTH
  static String loginAPI = 'school-admin/auth/login';
  static String registerAPI = 'auth/register';
  static String sendOTP = 'auth/send/otp';
  static String verifyOTP = 'auth/verify/otp';
  static String createNewPassword = 'auth/forgot/password';

  /// NURTURE LAB
  static String getGrades = 'school-admin/section/grades';
  static String getMasterSubjects = 'subject/read';
  static String getSchoolAdminSubjects = 'school-admin/subject/readByBranchId?branchId=';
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
  static String getStudentBySectionId = 'school-admin/student-bundle/assigned/students/by/section';
  static String updateStudentByCourseAssigned = 'school-admin/student-bundle/update';
  static String getRecentCourses = 'school-admin/track/recent/course';
  static String markSubtopicViewed = 'school-admin/track/progress/sub-topic';
  static String getCourseProgress = 'school-admin/track/progress/course';
  static String createCourse = 'course/create';
  static String updateCourse = 'course/update';
  static String getCreatedCourses = 'course/read/byUser';
  static String getSkills = 'skill/read';
  static String getMethodologies = 'methodology/read';
  static String getQrContent = 'qr-content/read/id';
  static String createTopic = 'topic/create';
  static String getTopicDetails = 'topic/read';
  static String updateTopic = 'topic/update';
  static String deleteTopic = 'topic/delete';
  static String createSubtopic = 'subtopic/create';
  static String getSubtopicsForTopic = 'subtopic/read';
  static String getSubtopicDetails = 'subtopic/read/by-id';
  static String updateSubtopic = 'subtopic/update';
  static String deleteSubtopic = 'subtopic/delete';
  static String createTabForSubtopic = 'sub-topic-tab';
  static String getTabBySubtopicId = 'sub-topic-tab/all';
  static String deleteTab = 'sub-topic-tab/delete';
  static String createOrGetOrDeleteContent = 'course-content';
  static String reorderContentPriority = 'course-content/priority';
  static String createContent = 'course-content';
  static String getAllCoursesViewPlanner = 'course-planner/read';
  static String getDailyActivitiesByCourseId = 'activity-manager/readByCourseId';
  static String getViewPlannerByCourseId = 'course/planner';
  static String getAllCoursePlannerUpdateProgress = 'course-planner-update/read';
  static String createCoursePlannerUpdateProgress = 'course-planner-update/create';
  static String deleteCoursePlannerUpdateProgress = 'course-planner-update/delete';

  /// PROFILE
  static String getEmployeeDetails = 'staff/readByUserId';
  static String getGenderDetails = 'school-admin/lookupType/read?typeName=Gender';
  static String getBloodDetails = 'school-admin/lookupType/read?typeName=Blood Group';
  static String getMaritalDetails = 'school-admin/lookupType/read?typeName=Marital Status';
  static String getNationalityDetails = 'school-admin/lookupType/read?typeName=Nationality';
  static String getSalutationsDetails = 'school-admin/lookupType/read?typeName=Salutation';
  static String getRelationsDetails = 'school-admin/lookupType/read?typeName=Relation';
  static String getDegreeDetails = 'school-admin/lookupType/read?typeName=Degree';
  static String getEmployeeTypeDetails = 'school-admin/lookupType/read?typeName=Employment Type';
  static String getAddressTypeDetails = 'school-admin/lookupType/read?typeName=Address Type';
  static String updateAboutMe = 'staff/updateByUserId';
  static String updateQualifications = 'staff/updateArrByUserId';
  static String getCountryDetails = 'national-identifier-master/read';
  static String updateAwards = 'staff/updateAwardsByUserId';
  static String updatePassword = 'staff/updatePassword';

  ///EBOOK
  static String getAssignedEbook = 'school-admin/bundle/assigned/ebooks';


  /// MEDIA
  static String recentViewedContent = 'school-admin/contentViewLog/read';
  static String createContentViewLog = 'school-admin/contentViewLog/create';
  static String getPlayList = 'school-admin/playlist/read';
  static String createPlayList = 'school-admin/playlist/create';
  static String updatePlayList = 'school-admin/playlist/updateContent';

  /// FLASHCARDS
  static const String getFlashcardCategory = 'flashCardCategory/read';
  static const String getFlashcardSets = 'flashCardSet/get';
  static const String getAssignedFlashcards = 'school-admin/bundle/assigned/flashCardSets/';
  static const String createFlashcardSets = 'flashCardSet/create';
  static const String deleteFlashcardSets = 'flashCardSet/delete/'; //add id of flashcard to be deleted
  static const String updateFlashcardSets = 'flashCardSet/update/';  //add id of flashcard to be updated

  /// DIGITAL LIBRARY
  static String getFolderList = 'school-admin/folders/read';
  static String getMediaDashboardContent = 'content/readByContentType?contentType=Video&contentType=Audio&includeInDigitalLibrary=1';
  static String getDocument = 'content/readByContentType?contentType=Document&includeInDigitalLibrary=1';
  static String getDigitalLibraryContentByFolderId = 'school-admin/planner/readByFolderId?folderId=';

  /// QUESTION MANAGEMENT
  static String getTopics = 'question-topic/read';
  static String getDifficultyLevelLookups = 'lookupType/read?typeName=Diffficulty Level';
  static String getQuestionScoreLookups = 'lookupType/read?typeName=Question Score';
  static String getQuestionFormLookups = 'lookupType/read?typeName=Question_Form';
  static String createQuestion = 'question/create';
  static String getAllQuestion = 'question/read/all?isInactive=1';

  /// MONITOR PROGRESS
  static const String prePrimaryProgress = 'monitor/pre-primary/courses/progress/';
  static const String primaryProgress = 'monitor/completed/subtopic/progress/';

}
