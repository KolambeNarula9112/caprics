import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/bottomSheets/media/add_to_playlist.dart';
import 'package:caprics/widgets/screen_navigation_widgets.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_downloader/flutter_file_downloader.dart';
import 'package:provider/provider.dart';

class DashboardContentMoreOptions extends StatefulWidget {
  final DashboardContentModel contentItem;
  const DashboardContentMoreOptions({required this.contentItem, super.key});

  @override
  State<DashboardContentMoreOptions> createState() => _DashboardContentMoreOptionsState();
}

class _DashboardContentMoreOptionsState extends State<DashboardContentMoreOptions> {
  late DashboardContentModel contentItem;

  @override
  void initState() {
    super.initState();
    contentItem = widget.contentItem;
    debugPrint('contentItem $contentItem');
  }


  @override
  Widget build(BuildContext context) {
    return Consumer<FloatingPlayerWidgetProvider>(
      builder: (context, value, child) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: -35,
              right: 15,
              child: InkWell(
                child: const Icon(
                  Icons.close,
                  size: 35,
                  color: Colors.white,
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20,right: 10,top: 25,bottom: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: (){
                      value.addContentInQueue(contentItem);
                      popScreen(context);
                    },
                    child: Row(
                      children: [
                        Image.asset('assets/icons/play_next.png',height: 25,),
                        const SizedBox(width: 15,),
                        Text('Play next in queue',style: setTextStyle(16, FontWeight.w500),)
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: InkWell(
                      onTap: (){
                        showModalBottomSheet(
                            // isScrollControlled: true,
                            backgroundColor: Colors.white,
                            context: context,
                            builder: (context) => AddToPlaylist(contentId: contentItem.id!,));
                        // savePlayListBottomSheet(context);
                      },
                      child: Row(
                        children: [
                          Image.asset('assets/icons/save_playlist.png',height: 25,),
                          const SizedBox(width: 15,),
                          Text('Save to playlist',style: setTextStyle(16, FontWeight.w500),)
                        ],
                      ),
                    ),
                  ),
                  if(contentItem.visibility == 'Public' && (contentItem.contentUrl ?? '').contains('s3'))
                    InkWell(
                      onTap: () async {
                        await FileDownloader.downloadFile(
                            url: (contentItem.contentUrl ?? '').contains('vimeo')? '${contentItem.contentUrl}': '${contentItem.contentUrl}' ,
                            name: "${contentItem.title}",
                            notificationType: NotificationType.all,
                            onProgress: (String? fileName, double progress) {
                              debugPrint('FILE ${contentItem.title} HAS PROGRESS $progress');
                            },
                            onDownloadCompleted: (String path) {
                              debugPrint('FILE ${contentItem.title} DOWNLOADED TO PATH: $path');
                            },
                            onDownloadError: (String error) {
                              debugPrint('DOWNLOAD ERROR: $error');
                            }).then((value) => popScreen(context));
                      },
                      child: Row(
                        children: [
                          Image.asset('assets/icons/download.png',height: 25),
                          const SizedBox(width: 15,),
                          Text('Download ${contentItem.contentType == 'Audio'? 'Audio': 'Video'}',style: setTextStyle(16, FontWeight.w500),)
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
