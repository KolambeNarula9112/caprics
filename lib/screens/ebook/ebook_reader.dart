import 'dart:convert';

import 'package:caprics/utility/constants.dart';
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
            VocsyEpub.locatorStream.listen((locator) {
              print('###!@#!@#LOCATOR!!!: ${((locator))}');
              Constants.locator = jsonDecode(locator);
            });

            VocsyEpub.highlightStream.listen((event) {
              print('###!@#!@# 1 ${event}');

              Highlight highlight = Highlight.fromJson(jsonDecode(event));
              print('###!@#!@#HIGHLIGHT!!!: ${(event)}');
            });
            await VocsyEpub.openAsset(
              'assets/Benny-the-Hero-17.epub',
              lastLocation: EpubLocator.fromJson(
                Constants.locator
              ),
                highLights: [
                  Highlight.fromJson({
                    "id": "34",
                    "bookId": "69d75f08-1b4e-4ab3-8eb8-78060e90f78f",
                    "content": "Written",
                    "date": "Thu Jul 11 14:19:22 GMT+05:30 2024",
                    "type": "highlight_pink",
                    "pageNumber": 0,
                    "pageId": 0,
                    "rangy": "20\$27\$222\$highlight_blue\$",
                    "uuid": "fe1baaee-7dcc-404f-9427-cc8660db8236"
                  })
                ]);
          },
          child: Text('Open EPUB'),
        ),
      ),
    );
  }
}