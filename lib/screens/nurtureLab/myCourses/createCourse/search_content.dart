import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class SearchContent extends StatefulWidget {
  const SearchContent({super.key});

  @override
  State<SearchContent> createState() => _SearchContentState();
}

class _SearchContentState extends State<SearchContent> {

  List<DomainModel> allDomains = [];
  List<TaxanomyModel> allTaxanomy = [];
  DomainModel? selectedDomain;
  TaxanomyModel? selectedTaxonomy;

  @override
  void initState() {
    super.initState();
    getDomains().then((data) {
      allDomains = data;
    });
    getTaxanomies().then((data) {
      allTaxanomy = data;
    });
  }

  List contentTypes = [
    'Heading 1',
    'Heading 2',
    'Heading 3',
    'Domain',
    'Paragraph',
    'Ask a question',
    'To do',
    'Tip',
    'Quote',
    'Code',
    'Image',
    'Divider',
    'Audio',
    'Video',
    'Ordered List',
    'Unordered List',
    'Link',
    'File',
    'Table',
    'HTML',
    'PPT/PDF',
    'Flipbook',
    'AR/VR'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          getBackButtonSliverAppBar(context, 'Search'),
          SliverToBoxAdapter(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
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
                    )
                  ),
                ),
                const SizedBox(height: 10) ,
                Container(
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(248, 248, 248, 1)
                  ),
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: contentTypes.map((e) => InkWell(
                        onTap: () {
                          showWidgetDialogue(e);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(e, style: setTextStyle(16, FontWeight.w400),),
                        ),
                      )).toList()
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  showWidgetDialogue(widgetTitle) {
    showDialog(
        context: context,
        builder: (context) => StatefulBuilder(builder: (context, setStateFunc) {
          return AlertDialog(
              title: Text('Add ${widgetTitle.toString().toLowerCase()}'),
              content: getContentWidget(widgetTitle, setStateFunc),
              actions: [
                bottomSheetsButton(context, 'Save', () {Navigator.pop(context);})
              ],
          );
        })
    );
  }

  getContentWidget(widgetName, setStateFunc) {
    Widget widget = Container(height: 50, width: 50, color: Colors.red);
    switch(widgetName) {
      case 'Heading 1':
        widget = TextFormField(
          decoration: textInputDecoration.copyWith(
              hintText: 'Enter Heading 1',
              hintStyle: setTextStyle(18, FontWeight.w400, Colors.grey),
              contentPadding: const EdgeInsets.all(18)
          ),
          style: setTextStyle(18, FontWeight.bold),
        );
        break;
      case 'Heading 2':
        widget = TextFormField(
          decoration: textInputDecoration.copyWith(
              hintText: 'Enter Heading 2',
              hintStyle: setTextStyle(16, FontWeight.w400, Colors.grey),
              contentPadding: const EdgeInsets.all(18)
          ),
          style: setTextStyle(16, FontWeight.w800),
        );
        break;
      case 'Heading 3':
        widget = TextFormField(
          decoration: textInputDecoration.copyWith(
              hintText: 'Enter Heading 3',
              hintStyle: setTextStyle(14, FontWeight.w400, Colors.grey),
              contentPadding: const EdgeInsets.all(18)
          ),
          style: setTextStyle(14, FontWeight.w600),
        );
        break;
      case 'Domain':
        widget = DropdownButton2(
          isExpanded: true,
          underline: Container(),
          value: selectedDomain,
          buttonStyleData: ButtonStyleData(
              decoration: BoxDecoration(
                border: Border.all(
                    color: const Color.fromRGBO(26, 35, 47, 0.1),
                    width: 1),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.only(right: 10)
          ),
          iconStyleData: const IconStyleData(
              icon: Icon(Icons.keyboard_arrow_down_rounded)),
          hint: Text(
            'Domain',
            style: setTextStyle(14, FontWeight.w400, Colors.grey),
          ),
          dropdownStyleData: const DropdownStyleData(
            maxHeight: 150
          ),
          items: allDomains.map((domain) {
            return DropdownMenuItem(
                value: domain,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Image.network(Constants.capricsUploadsAPI+ domain.fileName, scale: 0.5,),
                      const SizedBox(width: 10),
                      Text(domain.name, style: setTextStyle(14, FontWeight.w400))
                    ],
                  ),
                )
            );
          }).toList(),
          onChanged: (val) {
            setStateFunc(() {
              selectedDomain = val;
            });
          },
        );
        break;
      case 'Paragraph':
      case 'Ask a question':
      case 'To do':
      case 'Tip':
      case 'Quote':
      case 'Code':
        widget = SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton2(
                isExpanded: true,
                underline: Container(),
                value: selectedTaxonomy,
                buttonStyleData: ButtonStyleData(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromRGBO(26, 35, 47, 0.1),
                          width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.only(right: 10)
                ),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(
                    maxHeight: 150
                ),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(Constants.capricsUploadsAPI+ taxanomy.fileName, scale: 0.5,),
                            const SizedBox(width: 10),
                            Text(taxanomy.name, style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      )
                  );
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Enter ${widgetName.toString().toLowerCase()}',
                  hintStyle: setTextStyle(14, FontWeight.w400, (widgetName == 'Code')? Colors.white: Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                  filled: true,
                  fillColor: (widgetName == 'Code')? Colors.grey: Colors.transparent,
                ),
                cursorColor: Colors.black,
                minLines: 6,
                maxLines: 6,
                style: (widgetName == 'Quote')?
                setTextStyle(
                  12,
                  FontWeight.w400,
                ).copyWith(fontStyle: FontStyle.italic):
                setTextStyle(12, FontWeight.w400, (widgetName == 'Code')? Colors.white: Colors.black),
              )
            ],
          ),
        );
        break;
      case 'Image':
        widget = SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButton2(
                isExpanded: true,
                underline: Container(),
                value: selectedTaxonomy,
                buttonStyleData: ButtonStyleData(
                    decoration: BoxDecoration(
                      border: Border.all(
                          color: const Color.fromRGBO(26, 35, 47, 0.1),
                          width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.only(right: 10)
                ),
                iconStyleData: const IconStyleData(
                    icon: Icon(Icons.keyboard_arrow_down_rounded)),
                hint: Text(
                  'Taxanomy',
                  style: setTextStyle(14, FontWeight.w400, Colors.grey),
                ),
                dropdownStyleData: const DropdownStyleData(
                    maxHeight: 150
                ),
                items: allTaxanomy.map((taxanomy) {
                  return DropdownMenuItem(
                      value: taxanomy,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          children: [
                            Image.network(Constants.capricsUploadsAPI+ taxanomy.fileName, scale: 0.5,),
                            const SizedBox(width: 10),
                            Text(taxanomy.name, style: setTextStyle(14.0, FontWeight.w400))
                          ],
                        ),
                      )
                  );
                }).toList(),
                onChanged: (val) {
                  setStateFunc(() {
                    selectedTaxonomy = val;
                  });
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Enter ${widgetName.toString().toLowerCase()}',
                  hintStyle: setTextStyle(14, FontWeight.w400, (widgetName == 'Code')? Colors.white: Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                  filled: true,
                  fillColor: (widgetName == 'Code')? Colors.grey: Colors.transparent,
                ),
                cursorColor: Colors.black,
                minLines: 6,
                maxLines: 6,
                style: (widgetName == 'Quote')?
                setTextStyle(
                  12,
                  FontWeight.w400,
                ).copyWith(fontStyle: FontStyle.italic):
                setTextStyle(12, FontWeight.w400, (widgetName == 'Code')? Colors.white: Colors.black),
              )
            ],
          ),
        );
        break;
    }


    return widget;
  }
}
