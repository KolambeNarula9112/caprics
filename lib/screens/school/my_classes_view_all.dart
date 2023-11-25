import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/filters.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MyClassesViewAll extends StatefulWidget {
  const MyClassesViewAll({super.key});

  @override
  State<MyClassesViewAll> createState() => _MyClassesViewAllState();
}

class _MyClassesViewAllState extends State<MyClassesViewAll> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'My Classes'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: textInputDecoration.copyWith(
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 20),
                        hintText: 'Search...',
                        hintStyle: setTextStyle(14, FontWeight.w400),
                        suffixIcon: const Padding(
                          padding:
                              EdgeInsets.only(top: 12, bottom: 12, right: 20),
                          child:
                              ImageIcon(AssetImage('assets/icons/search.png')),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  GestureDetector(
                    onTap: () {
                      showFiltersBottomSheet(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: const Color.fromRGBO(26, 35, 47, 0.1),
                              width: 1),
                          borderRadius: BorderRadius.circular(20)),
                      height: 50,
                      width: 35,
                      // padding: EdgeInsets.all(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Image.asset(
                          'assets/icons/filter.png',
                          scale: 1.6,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 30,),
              for(int i=0; i<6; i++)
                Column(
                  children: [
                    Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color.fromRGBO(26, 35, 47, 0.3), width: 1),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 30,
                                    alignment: AlignmentDirectional.center,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: appColorYellow,
                                        boxShadow: [
                                          BoxShadow(
                                              color: Colors.grey.withOpacity(0.4),
                                              offset: const Offset(0, 1),
                                              blurRadius: 20,
                                              spreadRadius: 1
                                          )
                                        ]
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(6.0),
                                      child: Text('1A', style: setTextStyle(14, FontWeight.w600),),
                                    ),
                                  ),
                                  const SizedBox(width: 15,),
                                  Text('Grade 1', style: setTextStyle(16, FontWeight.w600),),
                                ],
                              ),
                              Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),
                                      color: appColorYellow,
                                      boxShadow: [
                                        BoxShadow(
                                            color: Colors.grey.withOpacity(0.4),
                                            offset: const Offset(0, 1),
                                            blurRadius: 20,
                                            spreadRadius: 1
                                        )
                                      ]
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                                    child: Text('Ms. Sonia Gupta', style: setTextStyle(14, FontWeight.w600),),
                                  )
                              )
                            ],
                          ),
                          const SizedBox(height: 12,),
                          Row(
                            children: [
                              SizedBox(
                                  height: 30,
                                  width: 30,
                                  child: Image.asset('assets/icons/student.png'),
                              ),
                              const SizedBox(width: 15,),
                              Text('Student - 30', style: setTextStyle(16, FontWeight.w500),)
                            ],
                          )
                        ],
                      ),
                    ),
              ),
                    const SizedBox(height: 12,)
                  ],
                )

            ],
          ),
        ),
      ),
    );
  }
}
