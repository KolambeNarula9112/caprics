import 'package:caprics/models/mediaModels/recent_viewed_content__models.dart';
import 'package:caprics/services/media/recentContent/create_content_viewlog.dart';
import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/app_bar_widgets.dart';
import 'package:caprics/widgets/bottomSheets/media/draggable_bottom_sheet.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ViewAllRecentViewedMedia extends StatefulWidget {
  final List<RecentViewedContentModel> recentViewedContent;
  const ViewAllRecentViewedMedia({super.key, required this.recentViewedContent});

  @override
  State<ViewAllRecentViewedMedia> createState() => _ViewAllRecentViewedMediaState();
}

class _ViewAllRecentViewedMediaState extends State<ViewAllRecentViewedMedia> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FloatingPlayerWidgetProvider>(
      builder: (context, floatingPlayer, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: floatingPlayer.getBottomPlayerVisibilityStatus
              ? AppBar(automaticallyImplyLeading: false, toolbarHeight: 0)
              : getBackButtonAppBar(context, 'Continue for ${Constants.userName}'),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.recentViewedContent.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.25
                  ),
                  itemBuilder: (context, index) {
                    final contentItem = widget.recentViewedContent[index];
                    return contentItem.contentId!=null?
                    Padding(
                      padding: const EdgeInsets.only(left: 10, right: 5),
                      child: GestureDetector(
                        onTap: () {
                          floatingPlayer.setBottomPlayerVisibilityStatus(true);
                          floatingPlayer.flushQueue(true);
                          floatingPlayer.addContentInQueue(contentItem.contentId!);
                          floatingPlayer.setHeightOfBottomSheet(MediaQuery.of(context).size.height);
                          createContentViewLog(context, contentItem.contentId!.id!, DateTime.now());
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              clipBehavior: Clip.antiAlias,
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(10)),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  (contentItem.contentId?.thumbnail?.fileName != null)?
                                  Image.network(
                                      (contentItem.contentId?.thumbnail?.fileName ?? '').contains('s3')?
                                      (contentItem.contentId?.thumbnail?.fileName ?? ''):
                                      Constants.capricsUploadsAPI+ (contentItem.contentId?.thumbnail?.fileName ?? '')
                                  ):
                                  Image.asset(
                                      'assets/images/media1.png'
                                  ),
                                  contentItem.contentId?.contentType?.toLowerCase() == 'video'?
                                  Image.asset(
                                    'assets/icons/playVideo.png',
                                    scale: 1.9,
                                  ):
                                  Image.asset(
                                    'assets/icons/playMusic.png',
                                    scale: 1.9,
                                  )
                                ],
                              ),
                            ),
                            Text(
                              (contentItem.contentId?.title ?? 'Title'),
                              style: setTextStyle(10, FontWeight.w500),
                              softWrap: true,
                              maxLines: 3,
                            ),
                          ],
                        ),
                      ),
                    ):
                    const SizedBox.shrink();
                  }
              ),
            ),
          ),
          bottomSheet: floatingPlayer.getBottomPlayerVisibilityStatus?
          const DraggableBottomSheet():
          const SizedBox.shrink(),
        );
      }
    );
  }
}
