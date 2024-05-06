import 'dart:convert';
import 'dart:io';
import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/models/downloads/downloaded_course.dart';
import 'package:caprics/models/lessonPlanModel/domain_model.dart';
import 'package:caprics/models/lessonPlanModel/taxanomy_model.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DownloadedLessonPlan extends StatefulWidget {
  final List<DownloadPageModel> page;
  const DownloadedLessonPlan({super.key, required this.page});

  @override
  State<DownloadedLessonPlan> createState() => _DownloadedLessonPlanState();
}

class _DownloadedLessonPlanState extends State<DownloadedLessonPlan> {

  List<DomainModel> allDomains = [];
  List<TaxanomyModel> allTaxanomy = [];

  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    if(sharedPreferences.getString(Constants.domainKey) != null) {
      String domain = sharedPreferences.getString(Constants.domainKey) as String;
      debugPrint('domain!@# $domain');
      allDomains = List.from(jsonDecode(domain)).map((e) => DomainModel.fromJson(e)).toList();
      if(mounted) {
        setState(() {});
      }
    }
    if(sharedPreferences.getString(Constants.taxanomyKey) != null) {
      String taxanomy = sharedPreferences.getString(Constants.taxanomyKey) as String;
      allTaxanomy = List.from(jsonDecode(taxanomy)).map((e) => TaxanomyModel.fromJson(e)).toList();
      if(mounted) {
        setState(() {});
      }
    }
  }

  getDomain(DownloadPageModel page) {
    DomainModel? dom;

    for(var domain in allDomains) {
      if(domain.id == page.content?.domain) {
        dom = domain;
      }
    }
    if(dom != null){
      return Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: getColorFromHexString(dom.colorCode),
                image: DecorationImage(
                    image: FileImage(File(dom.fileName.replaceAll('%20', ' '))),
                    fit: BoxFit.fitHeight)
            ),
            padding: const EdgeInsets.all(5),
          ),
          const SizedBox(width: 8),
          Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/domain_underline_black.png'),
                  alignment: AlignmentDirectional.bottomCenter,
                  fit: BoxFit.fitWidth,
                ),
              ),
              child: Text(
                  dom.name,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                      fontFamily: 'Poppins',
                      height: 2.2
                  )
              )
          ),
        ],
      );
    } else{
      return getCircularProgressIndicator();
    }

  }

  Widget getPageWidget(DownloadPageModel page) {
    switch (page.type) {
      case "domain":
        return getDomain(page);
      case "table":
      case "html":
      case "paragraph":
      case "quote":
      case "code":
      case "image":
      case "images":
      case "mindmap":
      case "audio":
      case "video":
      case "orderedlist":
      case "unorderedlist":
      case "link":
      case "file":
      case "document":
      case "ask a question":
      case "todo":
      case "tip":
        // return getParagraph(page);
      case "heading1":
        return Text(
          page.content?.text ?? '',
          style: setTextStyle(18, FontWeight.bold),
        );

      case "heading2":
        return Text(
            page.content?.text ?? '',
            style: setTextStyle(16, FontWeight.w800)
        );

      case "heading3":
        return Text(
          page.content?.text ?? '',
          style: setTextStyle(14, FontWeight.w600),
        );
      case "divider":
        return const Divider();
    }
    return Text(page.type ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < widget.page.length; i++)
              Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  getPageWidget(widget.page[i])
                ],
              ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
