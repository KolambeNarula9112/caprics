import 'dart:convert';
import 'package:caprics/screens/ebook/ebook_view.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:flutter/material.dart';
import 'package:vocsy_epub_viewer/epub_viewer.dart';

class EbookReader extends StatefulWidget {
  const EbookReader({super.key});

  @override
  State<EbookReader> createState() => _EbookReaderState();
}

class _EbookReaderState extends State<EbookReader> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('EPUB Reader'),
      ),
      body: Center(
        child: ElevatedButton(
<<<<<<< HEAD
          // onPressed: () => _openEpub(context),

          onPressed: ()  async {
            //TODO
            /*VocsyEpub.setConfig(
>>>>>>> 84155620f043ddfbddd4f9ae6b740eb0e0f60e62
=======
          onPressed: false? () {
            nextScreen(context, EbookView());
          }
          : ()  async {
            VocsyEpub.setConfig(
>>>>>>> 3ec0b637b85e24b7f3e89147095d546e263cf67b
              themeColor: Theme.of(context).primaryColor,
              identifier: "iosBook",
              scrollDirection: EpubScrollDirection.ALLDIRECTIONS,
              allowSharing: true,
              enableTts: true,
              nightMode: false,
            );
            VocsyEpub.locatorStream.listen((locator) {
              print('###!@#!@#LOCATOR!!!: ${((locator))}');
              Constants.locator = jsonDecode(locator);
            });

            VocsyEpub.highlightStream.listen((event) {
              print('###!@#!@# 1 ${event}');

              Highlight highlight = Highlight.fromJson(jsonDecode(event));
              print('###!@#!@#HIGHLIGHT!!!: ${(highlight)}');
            });
            await VocsyEpub.openAsset(
              'assets/Benny-the-Hero-17.epub',
              lastLocation: EpubLocator.fromJson(
                Constants.locator
              ),
                highLights: [Highlight.fromJson({
                    "id": "7",
                    "bookId": "69d75f08-1b4e-4ab3-8eb8-78060e90f78f",
                    "content": "gains",
                    "date": "Sat Jul 13 12:29:04 GMT+05:30 2024",
                    "type": "highlight_blue",
                    "pageNumber": 1,
                    "pageId": 1,
                    "rangy": "631\$636\$1\$highlight_blue\$",
                    "uuid": "519941a0-f54a-47a2-85dd-a5eb8ead3042"
                  })
                ]);
          },
          child: Text('Open EPUB'),
        ),
      ),
    );
  }
}