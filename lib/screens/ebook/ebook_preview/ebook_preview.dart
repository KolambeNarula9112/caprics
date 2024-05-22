import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/ebook/ebook_preview/ebook_pages.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EbookPreview extends StatefulWidget {
  final String imagePath;
  const EbookPreview({super.key,required this.imagePath});

  @override
  State<EbookPreview> createState() => _EbookPreviewState();
}

class _EbookPreviewState extends State<EbookPreview> {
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
                  child: Image.asset(
                    widget.imagePath,
                    fit: BoxFit.cover,
                  ),

                ),
              ),
              vGap(10),
              Text('Monster',style: setTextStyle(24, FontWeight.w700),),
              InkWell(
                onTap: (){
                  nextScreen(context, const EbookPages());
                },
                child: Text('“Lorem ipsum dolor”',style: setTextStyle(20, FontWeight.w500,appColorBlack.withOpacity(.50)),)),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text('Written By',style: setTextStyle(18, FontWeight.w500,appColorBlack.withOpacity(.50))),
                      Text('Jacob Jones',style: setTextStyle(20, FontWeight.w700),),
                    ],
                  ),
                  Column(
                    children: [
                      Text('Written By',style: setTextStyle(18, FontWeight.w500,appColorBlack.withOpacity(.50))),
                      Text('Ellen Jenny',style: setTextStyle(20, FontWeight.w700),),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
