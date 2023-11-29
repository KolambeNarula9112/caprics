import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

bool checkbox1 = false,
    checkbox2 = false,
    checkbox3 = false,
    checkbox4 = false,
    checkbox5 = false;
List filters = [
  ['Class 1', false],
  ['Class 2', false],
  ['Class 3', false],
  ['Caprics Course', false],
  ['No. of Students', false],
];
RangeValues values = const RangeValues(0, 120);
SfRangeValues value = const SfRangeValues(0, 100);


showFiltersBottomSheet(context) {
  RangeLabels labels = RangeLabels('${values.start.toInt().toString()} students', '${values.end.toInt().toString()} students');
  showModalBottomSheet(
    context: context,
    // isDismissible: false,
    isScrollControlled: true,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) {
        return SizedBox(
          width: double.maxFinite,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: -35,
                right: 15,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Icon(
                    Icons.close,
                    size: 35,
                    color: Colors.white,
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: SvgPicture.asset(
                                'assets/icons/backArrow.svg',
                                height: 18,
                              ),
                            ),
                          ),
                          Text(
                            'Filter',
                            style: setTextStyle(20, FontWeight.w600),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 20.0),
                        child: Text(
                          'Reset',
                          style: setTextStyle(18, FontWeight.w400),
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Class',
                          style: setTextStyle(22, FontWeight.w600),
                        ),
                        for (int i = 0; i < filters.length; i++)
                          Row(
                            children: [
                              Checkbox(
                                  value: filters[i][1],
                                  activeColor: appColorYellow,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  visualDensity:
                                      const VisualDensity(horizontal: -4.0),
                                  onChanged: (val) {
                                    setState(() {
                                      filters[i][1] = val!;
                                    });
                                  }),
                              const SizedBox(
                                width: 10,
                              ),
                              Text(
                                filters[i][0],
                                style: setTextStyle(17, FontWeight.w500),
                              )
                            ],
                          )
                      ],
                    ),
                  ),
                  const Divider(height: 0,),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Students',
                          style: setTextStyle(22, FontWeight.w600),
                        ),
                        // RangeSlider(
                        //     values: values,
                        //     labels: labels,
                        //     activeColor: appColorYellow,
                        //     divisions: 120,
                        //     min: 0,
                        //     max: 120,
                        //     onChanged: (newVal){
                        //       // values = newVal;
                        //       setState(() {
                        //         values = newVal;
                        //         labels = RangeLabels('${values.start.toInt().toString()} students', '${values.end.toInt().toString()} students');
                        //         // debugPrint('range ${values.start} - ${values.end}');
                        //       });
                        //     }
                        // ),
                        SfRangeSlider(
                          min: 0,
                          max: 100,
                          values: value,
                          interval: 100,
                          showTicks: false,
                          showLabels: false,
                          enableTooltip: true,
                          shouldAlwaysShowTooltip: false,
                          activeColor: appColorYellow,
                          // tooltipShape: const SfPaddleTooltipShape(),
                          stepSize: 1,
                          tooltipTextFormatterCallback: (_, str) {
                            return '$str student';
                          },
                          // minorTicksPerInterval: 2,
                          onChanged: (val){
                            setState(() {
                              value = val;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional.center,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size(MediaQuery.of(context).size.width*0.6, 50),
                          backgroundColor: appColorYellow
                      ),
                      onPressed: (){},
                      child: Text('Apply', style: setTextStyle(19, FontWeight.w600),),
                    ),
                  ),
                  const SizedBox(height: 20,),
                ],
              )
            ],
          ),
        );
      },
    ),
  );
}
