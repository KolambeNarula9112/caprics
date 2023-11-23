import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EmptySchoolTab extends StatefulWidget {
  const EmptySchoolTab({super.key});

  @override
  State<EmptySchoolTab> createState() => _EmptySchoolTabState();
}

class _EmptySchoolTabState extends State<EmptySchoolTab> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
            children: [
              const SizedBox(height: 100,),
              Text('You are not added by any school.', style: setTextStyle(18, FontWeight.w400),),
              Image.asset('assets/images/schoolEmptyTab.png')
            ],
        ),
      ),
    );
  }
}
