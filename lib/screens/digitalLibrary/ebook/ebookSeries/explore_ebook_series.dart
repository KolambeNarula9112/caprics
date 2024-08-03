import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/screens/digitalLibrary/ebook/ebook_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class ExploreEbookSeries extends StatefulWidget {
  final EbookSeries ebookSeries;
  final List<Ebook> ebooks;
  const ExploreEbookSeries({super.key, required this.ebookSeries, required this.ebooks});

  @override
  State<ExploreEbookSeries> createState() => _ExploreEbookSeriesState();
}

class _ExploreEbookSeriesState extends State<ExploreEbookSeries> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, 'Explore the series'),
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.builder(
                  shrinkWrap: true,
                  itemCount: widget.ebookSeries.books.length,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 8,
                      childAspectRatio: 1.3
                  ),
                  itemBuilder: (context, index) {
                    Ebook? ebook;
                    for(var item in widget.ebooks) {
                      if(item.id == widget.ebookSeries.books[index]) {
                        ebook = item;
                        break;
                      }
                    }
                    return ebook != null?
                    GestureDetector(
                      onTap: () {
                        nextScreen(context, EbookDetails(ebook: ebook!));
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(0.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child:  Image.network(
                                      ebook.coverImage,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          vGap(5),
                          Text(ebook.title,style: setTextStyle(10, FontWeight.w500,),overflow: TextOverflow.ellipsis,),
                          vGap(2),
                          Text(ebook.author[0],style: setTextStyle(8, FontWeight.w600,appColorYellow),),
                        ],
                      ),
                    ):
                    const SizedBox.shrink();
                  }
              ),
            ),
          )
      ),
    );
  }
}
