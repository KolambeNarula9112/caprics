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
                          // showWidgetDialogue(e);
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


}
