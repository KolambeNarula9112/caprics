import 'package:caprics/stateManagementProviders/downloads/downloaded_documents_provider.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_courses_provider.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_ebook_provider.dart';
import 'package:caprics/stateManagementProviders/downloads/downloaded_flashcard_provider.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';
import 'package:caprics/stateManagementProviders/media/get_all_playlist_provider.dart';
import 'package:caprics/stateManagementProviders/media/recent_viewed_content_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/assignedCourses/recent_courses_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/course_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/created_course_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_subtopics_by_topic_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/myCourse/get_topics_by_course_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/student_progress_details_provider.dart';
import 'package:caprics/stateManagementProviders/nurtureLab/viewPlanner/planner_update_progress_provider.dart';
import 'package:caprics/stateManagementProviders/profile/about_me_provider.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/stateManagementProviders/profile/new_video_playlist_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:caprics/stateManagementProviders/media/monitor_progress_provider.dart';

List<SingleChildWidget> providers = [
  ChangeNotifierProvider(create: (_) => StudentProgressDetailsProvider()),
  ChangeNotifierProvider(create: (_) => CourseProgressDetailsProvider()),
  ChangeNotifierProvider(create: (_) => PlannerUpdateProgressProvider()),
  ChangeNotifierProvider(create: (_) => FloatingPlayerWidgetProvider()),
  ChangeNotifierProvider(create: (_) => DownloadedDocumentsProvider()),
  ChangeNotifierProvider(create: (_) => RecentViewedContentProvider()),
  ChangeNotifierProvider(create: (_) => DownloadedFlashcardProvider()),
  ChangeNotifierProvider(create: (_) => DownloadedCoursesProvider()),
  ChangeNotifierProvider(create: (_) => SubtopicsByTopicProvider()),
  ChangeNotifierProvider(create: (_) => DownloadedEbookProvider()),
  ChangeNotifierProvider(create: (_) => MonitorProgressProvider()),
  ChangeNotifierProvider(create: (_) => TopicsByCourseProvider()),
  ChangeNotifierProvider(create: (_) => UpdateSaveListProvider()),
  ChangeNotifierProvider(create: (_) => GetAllPlaylistProvider()),
  ChangeNotifierProvider(create: (_) => RecentCoursesProvider()),
  ChangeNotifierProvider(create: (_) => CreatedCourseProvider()),
  ChangeNotifierProvider(create: (_) => FlashcardProvider()),
  ChangeNotifierProvider(create: (_) => UpdateProvider()),
];