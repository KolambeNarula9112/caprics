import 'dart:io';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/services/nurtureLab/get_course_details.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/buttons/bottom_sheets_button.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:pluto_grid/pluto_grid.dart';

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
  File? file;
  String? proofTitle = 'select a file';
  List listTextControllers = [TextEditingController()];
  final QuillController quillController = QuillController.basic();
  final List<PlutoColumn> columns = [];
  final List<PlutoRow> rows = [];
  // late PlutoGridStateManager stateManager;

  List<DataColumn> tableColumns = [
    DataColumn(label: Text('Column 1'),),
    DataColumn(label: Text('Column 2'),),
    DataColumn(label: Text('Column 3'),),
  ];

  List<DataRow> tableRows = [
    DataRow(cells: [
      DataCell(Text("1")),
      DataCell(Text("Alex")),
      DataCell(Text("Anderson")),
    ]),
    DataRow(cells: [
      DataCell(Text("2")),
      DataCell(Text("John")),
      DataCell(Text("Anderson")),
    ]),
  ];


  @override
  void initState() {
    super.initState();
    getDomains().then((data) {
      allDomains = data;
    });
    getTaxanomies().then((data) {
      allTaxanomy = data;
    });
    columns.addAll([
      PlutoColumn(
        title: 'name',
        field: 'name_field',
        type: PlutoColumnType.text(),
      ),
      PlutoColumn(
        title: 'age',
        field: 'age_field',
        type: PlutoColumnType.number(),
      ),
    ]);

    rows.addAll([
      PlutoRow(cells: {
        'name_field': PlutoCell(value: 'Mike.'),
        'age_field': PlutoCell(value: 20),
      }),
      PlutoRow(cells: {
        'name_field': PlutoCell(value: 'John.'),
        'age_field': PlutoCell(value: 21),
      }),
    ]);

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


  Future pickFile(type, setStateFunc) async{
    FileType fileType = FileType.any;
    if(type == 'Image') {
      fileType = FileType.image;
    } else if(type == 'Audio') {
      fileType = FileType.audio;
    } else if(type == 'Video') {
      fileType = FileType.video;
    }
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: fileType
    );
    if(result == null) return;
    final imageTemp = File(result.files.single.path ?? "");
    List? path;
      file = imageTemp;
      path = file!.path.split('/');
      proofTitle = path[path.length-1].toString();
      setStateFunc(() {});
  }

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
    file = null;
    proofTitle = 'select a file';
    listTextControllers = [TextEditingController()];
    setState(() {});
    showDialog(
        context: context,
        builder: (context) => StatefulBuilder(builder: (context, setStateFunc) {
          return AlertDialog(
              scrollable: true,
              title: Text('Add ${widgetTitle.toString().toLowerCase()}'),
              content: getContentWidget(widgetTitle, setStateFunc),
              actions: [
                bottomSheetsButton(
                    context, 'Save',
                    () {
                      for(var e in listTextControllers) {
                        debugPrint('list ${e.text}');
                      }

                      Navigator.pop(context);
                    })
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
      case 'Audio':
      case 'Video':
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
              const SizedBox(height: 15,),
              TextFormField(
                readOnly: true,
                cursorColor: Colors.black,
                decoration: textInputDecoration.copyWith(
                    hintText: proofTitle,
                    hintStyle: setTextStyle(14, FontWeight.w400, proofTitle == 'select a file'? Colors.grey: Colors.black),
                    suffixIcon: Image.asset('assets/icons/link.png', color: Colors.grey),
                    suffixIconConstraints: const BoxConstraints(maxHeight: 18, maxWidth: 45, minHeight: 18, minWidth: 45),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                ),
                style: setTextStyle(14, FontWeight.w400),
                onTap: () {
                  pickFile(widgetName, setStateFunc);
                },
                validator: (val) {
                  if (proofTitle == 'select a file') {
                    return 'Please select an file.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Enter caption',
                  hintStyle: setTextStyle(14, FontWeight.w400, (widgetName == 'Code')? Colors.white: Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                  filled: true,
                  fillColor: (widgetName == 'Code')? Colors.grey: Colors.transparent,
                ),
                cursorColor: Colors.black,
                minLines: 4,
                maxLines: 4,
                style: setTextStyle(14, FontWeight.w400, Colors.black),
              )
            ],
          ),
        );
        break;
      case 'Divider':
        widget = const Divider();
        break;
      case 'Ordered List':
      case 'Unordered List':
        widget = SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: listTextControllers.map((e) {
                    int index = listTextControllers.indexOf(e);
                    return Column(
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: TextFormField(
                                controller: e,
                                decoration: textInputDecoration.copyWith(
                                    hintText: 'Item ${index + 1}',
                                    hintStyle: setTextStyle(14, FontWeight.w400, Colors.grey),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 15)
                                ),
                                cursorColor: Colors.black,
                                style: setTextStyle(14, FontWeight.w400, Colors.black),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                listTextControllers.removeAt(listTextControllers.indexOf(e));
                                setStateFunc(() {});
                              },
                              child: Container(
                                child: Icon(Icons.remove_circle_outline_rounded),
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 5)
                      ],
                    );
                  }).toList()
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                    onPressed: () {
                      listTextControllers.add(TextEditingController());
                      setStateFunc(() {});
                    },
                    child: Text(
                        'Add item',
                      style: setTextStyle(14, FontWeight.w500),
                    )
                )
              ],
            ),
          ),
        );
        break;
      case 'Link':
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
              const SizedBox(height: 15,),
              TextFormField(
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Link Label',
                  hintStyle: setTextStyle(14, FontWeight.w400, Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                ),
                cursorColor: Colors.black,
                style: setTextStyle(14, FontWeight.w400, Colors.black),
              ),
              const SizedBox(height: 15),
              TextFormField(
                decoration: bottomSheetTextInputDecoration.copyWith(
                  hintText: 'Link',
                  hintStyle: setTextStyle(14, FontWeight.w400, Colors.grey),
                  contentPadding: const EdgeInsets.all(15),
                ),
                cursorColor: Colors.black,
                style: setTextStyle(14, FontWeight.w400, Colors.black),
              ),
            ],
          ),
        );
        break;
      case 'File':
      case 'PPT/PDF':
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
              const SizedBox(height: 15,),
              TextFormField(
                readOnly: true,
                cursorColor: Colors.black,
                decoration: textInputDecoration.copyWith(
                    hintText: proofTitle,
                    hintStyle: setTextStyle(14, FontWeight.w400, proofTitle == 'select a file'? Colors.grey: Colors.black),
                    suffixIcon: Image.asset('assets/icons/link.png', color: Colors.grey),
                    suffixIconConstraints: const BoxConstraints(maxHeight: 18, maxWidth: 45, minHeight: 18, minWidth: 45),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13)
                ),
                style: setTextStyle(14, FontWeight.w400),
                onTap: () {
                  pickFile(widgetName, setStateFunc);
                },
                validator: (val) {
                  if (proofTitle == 'select a file') {
                    return 'Please select an file.';
                  }
                  return null;
                },
              ),
            ],
          ),
        );
        break;
      case 'HTML':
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
              const SizedBox(height: 15,),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(color: const Color.fromRGBO(26, 35, 47, 0.1), width: 1),
                    borderRadius: BorderRadius.circular(10)
                ),
                child:
                QuillProvider(
                    configurations: QuillConfigurations(controller: quillController),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: const QuillToolbar(
                            configurations: QuillToolbarConfigurations(
                              multiRowsDisplay: false,
                              toolbarIconAlignment: WrapAlignment.start,
                              toolbarIconCrossAlignment: WrapCrossAlignment.start,
                              toolbarSectionSpacing: 0,
                            ),
                          ),
                        ),
                        const Divider(color: Color.fromRGBO(26, 35, 47, 0.1), thickness: 1, height: 1,),
                        QuillEditor(
                            configurations: QuillEditorConfigurations(
                              scrollable: true,
                              minHeight: MediaQuery.of(context).size.height*0.3,
                              padding: const EdgeInsets.all(10),
                            ),
                            focusNode: FocusNode(),
                            scrollController: ScrollController()
                        )
                      ],
                    )),
              ),
            ],
          ),
        );
        break;
      case 'Table':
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
              // DataTable(columns: tableColumns, rows: tableRows)
              PlutoGrid(
                  columns: columns,
                  rows: rows
              )
            ],
          ),
        );
    }


    return widget;
  }
}
