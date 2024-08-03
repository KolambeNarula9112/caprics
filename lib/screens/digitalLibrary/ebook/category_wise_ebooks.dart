import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/models/flashcard_and_ebook_category_model.dart';
import 'package:caprics/screens/digitalLibrary/ebook/ebook_details.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class CategoryWiseEbooks extends StatefulWidget {
  final FlashcardAndEbookCategoryModel category;
  final List<Ebook> ebooks;
  const CategoryWiseEbooks({required this.category, required this.ebooks, super.key});

  @override
  State<CategoryWiseEbooks> createState() => _CategoryWiseEbooksState();
}

class _CategoryWiseEbooksState extends State<CategoryWiseEbooks> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, widget.category.categoryName),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85
              ),
              itemCount: widget.ebooks.length,
              itemBuilder: (context, index) {
                Ebook currentEbook = widget.ebooks[index];
                return GestureDetector(
                  onTap: () {
                    nextScreen(context,EbookDetails(ebook: currentEbook));
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: SizedBox(
                            width: 165,
                            height: 170,
                            child: Image.network(currentEbook.coverImage, fit: BoxFit.cover)
                        ),
                      ),
                      Text(currentEbook.title, style: setTextStyle(12, FontWeight.w500,)),
                      Row(
                        children: currentEbook.author.map((e) => Text(e,style: setTextStyle(10, FontWeight.w600, appColorYellow))).toList(),
                      )
                    ],
                  ),
                );
              }
          ),
        )
      ),
    );
  }
}
