import 'package:epub_view/epub_view.dart';
import 'package:flutter/material.dart';

class EbookView extends StatefulWidget {
  const EbookView({super.key});

  @override
  State<EbookView> createState() => _EbookViewState();
}

class _EbookViewState extends State<EbookView> {
  late EpubController epubReaderController;

  @override
  void initState() {
    super.initState();
    epubReaderController = EpubController(
        document: EpubDocument.openAsset('assets/Benny-the-Hero-17.epub')
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: EpubViewActualChapter(
            controller: epubReaderController,
            builder: (chapterValue) => Text(
              chapterValue?.chapter?.Title?.replaceAll('\n', '').trim() ?? '',
              textAlign: TextAlign.start,
            ),
          ),
          actions: <Widget>[
            IconButton(
              icon: const Icon(Icons.save_alt),
              color: Colors.white,
              onPressed: () => _showCurrentEpubCfi(context),
            ),
          ],
        ),
      drawer: Drawer(
        child: EpubViewTableOfContents(controller: epubReaderController),
      ),
      body: EpubView(
          controller: epubReaderController
      ),
    );
  }

  void _showCurrentEpubCfi(context) {
    final cfi = epubReaderController.generateEpubCfi();

    if (cfi != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(cfi),
          action: SnackBarAction(
            label: 'GO',
            onPressed: () {
              epubReaderController.gotoEpubCfi(cfi);
            },
          ),
        ),
      );
    }
  }
}
