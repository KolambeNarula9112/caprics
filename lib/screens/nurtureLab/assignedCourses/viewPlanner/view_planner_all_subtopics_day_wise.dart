import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/models/viewPlannerModels/course_planner_by_course_id.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/sub_topic_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class ViewPlannerAllSubtopicsDayWise extends StatefulWidget {
  final List<Details> details;
  final CourseDetailsModel courseDetails;
  final CourseModel course;
  final int selectedIndex;
  final Function getStaffProgressByCourseCallback;

  const ViewPlannerAllSubtopicsDayWise({
    super.key,
    required this.course,
    required this.details,
    required this.selectedIndex,
    required this.courseDetails,
    required this.getStaffProgressByCourseCallback,
  });

  @override
  State<ViewPlannerAllSubtopicsDayWise> createState() => _ViewPlannerAllSubtopicsDayWiseState();
}

class _ViewPlannerAllSubtopicsDayWiseState extends State<ViewPlannerAllSubtopicsDayWise> {

  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CarouselSlider(
            items: widget.details.map((currentDetail) {

              SubTopicModel? passingSubtopic;
              for(var topic in widget.courseDetails.topics) {
                if(topic.id == currentDetail.topic?.id) {
                  for(var subtopic in (topic.subTopics)) {
                    if(subtopic.id == currentDetail.id) {
                      passingSubtopic = subtopic;
                      break;
                    }
                  }
                  if(passingSubtopic != null) {
                    break;
                  }
                }
              }
              if(passingSubtopic != null) {
                // currentSubtopicId = passingSubtopic.id;
                return SubTopicDetails(
                    widget.course,
                    currentDetail.topic?.topicName ?? '',
                    passingSubtopic,
                    widget.getStaffProgressByCourseCallback
                );
              }

              return const SizedBox.shrink();

            }).toList(),
            options: CarouselOptions(
                initialPage: selectedIndex,
                viewportFraction: 1.0,
                height: Constants.height,
                enableInfiniteScroll: false,
                onPageChanged: (index , reason) {

                },
                onScrolled: (value) {

                }
            )
        ),
      ),
    );
  }
}
