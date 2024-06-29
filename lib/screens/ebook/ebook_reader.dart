import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:vocsy_epub_viewer/epub_viewer.dart';

class EbookReader extends StatefulWidget {
  const EbookReader({super.key});

  @override
  State<EbookReader> createState() => _EbookReaderState();
}

class _EbookReaderState extends State<EbookReader> {
  void _openEpub(BuildContext context) {
    VocsyEpub.openAsset(
      'assets/Alpha (Ure Regan) (Z-Library).epub',
      // Other parameters can be specified here if needed
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('EPUB Reader'),
      ),
      body: Center(
        child: ElevatedButton(
          // onPressed: () => _openEpub(context),
          onPressed: ()  async {
            VocsyEpub.setConfig(
              themeColor: Theme.of(context).primaryColor,
              identifier: "iosBook",
              scrollDirection: EpubScrollDirection.ALLDIRECTIONS,
              allowSharing: true,
              enableTts: true,
              nightMode: false,
            );
            // get current locator
            VocsyEpub.locatorStream.listen((locator) {
              print('LOCATOR!!!: ${EpubLocator.fromJson(jsonDecode(locator))}');
            });
            await VocsyEpub.openAsset(
              'assets/Benny-the-Hero-17.epub',
              // lastLocation: EpubLocator.fromJson({
              //   "bookId": "2239",
              //   "href": "/OEBPS/ch06.xhtml",
              //   "created": 1539934158390,
              //   "locations": {"cfi": "epubcfi(/0!/4/4[simple_book]/2/2/6)"}
              // }),
            );
          },
          child: Text('Open EPUB'),
        ),
      ),
    );
  }
}