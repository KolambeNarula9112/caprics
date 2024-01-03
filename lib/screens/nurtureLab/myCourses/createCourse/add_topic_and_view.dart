import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';

class AddTopicAndView extends StatefulWidget {
  const AddTopicAndView({super.key});

  @override
  State<AddTopicAndView> createState() => _AddTopicAndViewState();
}

class _AddTopicAndViewState extends State<AddTopicAndView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) =>
        [getBackButtonSliverAppBar(context, 'Course Name')],
        body: SingleChildScrollView(),
      ),
    );
  }
}
