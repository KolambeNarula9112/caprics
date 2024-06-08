import 'package:caprics/models/courseModels/course.dart';
import 'package:caprics/models/course_details_model.dart';
import 'package:caprics/screens/nurtureLab/assignedCourses/courseCategory/sub_topic_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class AllSubtopicSliderView extends StatefulWidget {
  final TopicModel topic;
  final CourseModel course;
  final int selectedIndex;
  final Function getStaffProgressByCourseCallback;

  const AllSubtopicSliderView(
      {super.key, required this.course, required this.topic, required this.getStaffProgressByCourseCallback, required this.selectedIndex});

  @override
  State<AllSubtopicSliderView> createState() => _AllSubtopicSliderViewState();
}

class _AllSubtopicSliderViewState extends State<AllSubtopicSliderView> {

  late final TopicModel topic;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.selectedIndex;
    topic = widget.topic;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CarouselSlider(
            items: topic.subTopics.map((subtopic) {
              return SubTopicDetails(
                  widget.course,
                  topic.topicName ?? '',
                  subtopic,
                  widget.getStaffProgressByCourseCallback
              );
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
