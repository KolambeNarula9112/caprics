import 'package:caprics/screens/nurtureLab/studentProgress/student_progress_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/yellow_rounded_button.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:intl/intl.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class ClassAssignCourseInstructions extends StatefulWidget {
  const ClassAssignCourseInstructions({super.key});

  @override
  State<ClassAssignCourseInstructions> createState() => _ClassAssignCourseInstructionsState();
}

class _ClassAssignCourseInstructionsState extends State<ClassAssignCourseInstructions> {

  DateTime? selectedCheckInDate;
  TextEditingController dueDate = TextEditingController();


  Future<DateTime?> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );

    return picked;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          // floatHeaderSlivers: true,
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            getBackButtonSliverAppBar(
                context, 'Assign Course')
          ],
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 15,),
                TextFormField(
                  controller: dueDate,
                  readOnly: true,
                  decoration: bottomSheetTextInputDecoration.copyWith(
                      suffixIcon: const Padding(
                        padding:  EdgeInsets.symmetric(horizontal: 15),
                        child: ImageIcon(AssetImage('assets/icons/calendar.png'), color: Color.fromRGBO(21, 22, 23, 0.5),),
                      ),
                      suffixIconConstraints: const BoxConstraints(
                          maxWidth: 60
                      ),
                      hintText: 'Due Date',
                      hintStyle: setTextStyle(16, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.5))
                  ),
                  onTap: ()async{
                    await _selectDate(context).then((date){
                      if (date!= null){
                        dueDate.text = DateFormat('yyyy-MM-dd').format(date);
                        selectedCheckInDate = date;
                      }
                    });
                  },
                ),
                const SizedBox(height: 15,),
                TextFormField(
                  decoration: bottomSheetTextInputDecoration.copyWith(
                    hintText: 'Teacher\'s instructions',
                    hintStyle: setTextStyle(16, FontWeight.w400, const Color.fromRGBO(21, 22, 23, 0.5),),
                  ),
                  maxLines: 8,
                ),
                const Expanded(child: SizedBox()),
                Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                    child:  yellowRoundedButton((){nextScreen(context, const StudentProgressViewDetails());}, 'Save')
                )
              ],
            ),
          ),

        ),
      ),
    );
  }
}
