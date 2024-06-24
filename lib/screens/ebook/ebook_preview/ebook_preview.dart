import 'package:caprics/colors/colors.dart';
import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/screens/ebook/ebook_preview/ebook_pages.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EbookPreview extends StatefulWidget {
  final Ebook ebook;
  const EbookPreview({super.key, required this.ebook});

  @override
  State<EbookPreview> createState() => _EbookPreviewState();
}

class _EbookPreviewState extends State<EbookPreview> {
  late Ebook ebook;

  @override
  void initState() {
    super.initState();
    ebook = widget.ebook;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
           // mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height*.7,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    widget.ebook.coverImage,
                    fit: BoxFit.cover,
                  ),

                ),
              ),
              vGap(10),
              Text(ebook.title, style: setTextStyle(24, FontWeight.w700),),
              InkWell(
                onTap: (){
                  nextScreen(context, const EbookPages());
                },
                child: Text('“${ebook.description}”',style: setTextStyle(20, FontWeight.w500,appColorBlack.withOpacity(.50)),)),
              const Spacer(),
              Column(
                children: [
                  Text('Written By',style: setTextStyle(18, FontWeight.w500,appColorBlack.withOpacity(.50))),
                  Text(ebook.author[0],style: setTextStyle(20, FontWeight.w700),),
                ],
              ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //
              //     Column(
              //       children: [
              //         Text('Written By',style: setTextStyle(18, FontWeight.w500,appColorBlack.withOpacity(.50))),
              //         Text('Ellen Jenny',style: setTextStyle(20, FontWeight.w700),),
              //       ],
              //     )
              //   ],
              // )
            ],
          ),
        ),
      ),
    );
  }
}
