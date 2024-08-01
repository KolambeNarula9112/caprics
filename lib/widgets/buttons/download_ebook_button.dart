import 'package:caprics/helperFunctions/offlineSync/ebook/download_ebook_data.dart';
import 'package:caprics/models/digitalLibraryModels/ebookModels/assigned_ebooks_and_ebook_series.dart';
import 'package:caprics/widgets/circular_progress_indicator.dart';
import 'package:flutter/material.dart';

class DownloadEbookButton extends StatefulWidget {
  final Ebook ebook;
  const DownloadEbookButton({super.key, required this.ebook});

  @override
  State<DownloadEbookButton> createState() => _DownloadEbookButtonState();
}

class _DownloadEbookButtonState extends State<DownloadEbookButton> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
        visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
        padding: EdgeInsets.zero,
        onPressed: (){
          downloadEbookData(context, widget.ebook.toJson());
        },
        icon: Container(
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.withOpacity(0.3)
            ),
            padding: const EdgeInsets.all(6),
            alignment: Alignment.center,
            child: false?
            SizedBox(
                height: 20,
                width: 20,
                child: getCircularProgressIndicator()
            ):
            (false?
            const Icon(Icons.check, color: Colors.white, size: 18)  :
            const Icon(Icons.download_sharp, color: Colors.white, size: 18)
            )
        )
    );
  }
}
