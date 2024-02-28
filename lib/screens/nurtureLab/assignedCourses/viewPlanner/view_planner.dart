import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:flutter/material.dart';

class ViewPlannner extends StatefulWidget {
  const ViewPlannner({super.key});

  @override
  State<ViewPlannner> createState() => _ViewPlannnerState();
}

class _ViewPlannnerState extends State<ViewPlannner> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'View Planner',back: true),
    );
  }
}
