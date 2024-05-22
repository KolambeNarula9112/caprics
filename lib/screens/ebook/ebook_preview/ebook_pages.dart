import 'package:caprics/colors/colors.dart';
import 'package:caprics/screens/ebook/ebook_preview/ebook_page_slider.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/tag.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class EbookPages extends StatefulWidget {
  const EbookPages({super.key});

  @override
  State<EbookPages> createState() => _EbookPagesState();
}

class _EbookPagesState extends State<EbookPages> {
  final String dec = 'Lorem ipsum Lorem ipsum dolor sit amet consectetur. Lorem ipsum Lorem ipsum dolor sit amet consectetur. Lorem ipsum Lorem ipsum dolor sit amet consectetur. Adipiscing eget imperdiet quam justo elit. Ac ac orci a montes. Et eget turpis interdum neque. Egestas nisi leo eget cras ut. Neque hendrerit dictumst feugiat arcu tortor. Vulputate commodo non nunc tellus. Faucibus pretium scelerisque vitae justo in nec egestas et justo. Cras rutrum ut semper tellus. Sit sed vulputate venenatis viverra egestas blandit elementum. Lorem ipsum dolor sit amet consectetur. Adipiscing eget imperdiet quam justo elit. Ac ac orci a montes. Et eget turpis interdum neque. Egestas nisi leo eget cras ut. Neque hendrerit dictumst feugiat arcu tortor. Vulputate commodo non nunc tellus. Faucibus pretium scelerisque vitae justo in nec egestas et justo. Cras rutrum ut semper tellus. Sit sed vulputate venenatis viverra egestas blandit elementum.Lorem ipsum dolor sit amet consectetur. Adipiscing eget imperdiet quam justo elit. Ac ac orci a montes. Et eget turpis interdum neque. Egestas nisi leo eget cras ut.';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: getBackButtonAppBar(context, ''),
      body: SafeArea(
        child: SingleChildScrollView(
            child:Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 Text('Lorem ipsum',style: setTextStyle(18, FontWeight.w700),),
                  InkWell(
                      onTap: (){
                        nextScreen(context, EbookPageSlider());
                      },
                      child: Text(dec,style: setTextStyle(18, FontWeight.w400),)),
                  vGap(40),
                ],
              ),
            )
        ),
      ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(top:50,bottom: 10,left: 15,right: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Page 3 of 203',style: setTextStyle(12, FontWeight.w400),),
              Text('0%',style: setTextStyle(12, FontWeight.w400),),
            ],
          )
        )

    );
  }
}
