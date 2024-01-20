import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class SearchContent extends StatefulWidget {
  const SearchContent({super.key});

  @override
  State<SearchContent> createState() => _SearchContentState();
}

class _SearchContentState extends State<SearchContent> {

  List contentTypes = [
    'Heading 1',
    'Heading 2',
    'Heading 3',
    'Domain',
    'Paragraph',
    'Image',
    'Divider',
    'Audio',
    'Video',
    'PPT/PDF',
    'Math & Text',
    'Code Block'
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
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(248, 248, 248, 1)
                  ),
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: contentTypes.map((e) => Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(e, style: setTextStyle(16, FontWeight.w400),),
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
