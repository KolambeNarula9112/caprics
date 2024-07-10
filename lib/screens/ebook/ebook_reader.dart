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
              print('###!@#!@#LOCATOR!!!: ${(jsonDecode(locator))}');
              Constants.locator = jsonDecode(locator);
            });

            // VocsyEpub.highlightStream.listen((event) {
            //   print('###!@#!@#HIGHLIGHT!!!: ${(event)}');
            // });

            // get current locator




            await VocsyEpub.openAsset(
              'assets/Benny-the-Hero-17.epub',
              lastLocation: EpubLocator.fromJson(
                Constants.locator
              )
            );
          },
          child: Text('Open EPUB'),
        ),
      ),
    );
  }
}