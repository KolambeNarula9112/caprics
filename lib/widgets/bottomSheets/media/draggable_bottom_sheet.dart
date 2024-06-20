import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/bottomSheets/media/content_player_widgets/fullscreen_video_player.dart';
import 'package:caprics/widgets/snackbar.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DraggableBottomSheet extends StatefulWidget {
  const DraggableBottomSheet({super.key});

  @override
  DraggableBottomSheetState createState() => DraggableBottomSheetState();
}

class DraggableBottomSheetState extends State<DraggableBottomSheet> {
  bool isExpanded = false, showTooltip = false;

  @override
  void initState() {
    super.initState();
    // getController();
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<FloatingPlayerWidgetProvider>(
      builder: (context, value, child) {
        return WillPopScope(
          child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              height: value.getHeightOfBottomSheet,
              decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.0),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 0),
                ),
              ],
              ),
              child: value.getHeightOfBottomSheet == MediaQuery.of(context).size.height?
              FullScreenVideoPlayer():
              (
              value.getHeightOfBottomSheet == 60?
              GestureDetector(
                onTap: () {
                  // getController();
                  value.setHeightOfBottomSheet(MediaQuery.of(context).size.height);
                },
                child: Container(
                  // height: 60,
                  width: double.maxFinite,
                  alignment: AlignmentDirectional.centerStart,
                  child: Row(
                    // mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 100,
                        child: value.contentQueueGetter[0].thumbnail != null?
                        Image.network(
                          (value.contentQueueGetter[0].thumbnail?.fileName ?? '').contains('s3')?
                          (value.contentQueueGetter[0].thumbnail?.fileName ?? ''):
                          Constants.capricsUploadsAPI + (value.contentQueueGetter[0].thumbnail?.fileName ?? ''),
                          fit: BoxFit.cover,
                        ):
                        Image.asset(
                          'assets/images/media1.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text((value.contentQueueGetter[0].title ?? ''),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                softWrap: true,
                                style: setTextStyle(15, FontWeight.w600)),
                            Text(value.contentQueueGetter[0].description ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                softWrap: true,
                                style: setTextStyle(12, FontWeight.w500))
                          ],
                        ),
                      ),
                      // const Flexible(child: SizedBox(width: 10)),
                      IconButton(
                        onPressed: () {
                          value.setBottomPlayerVisibilityStatus(false);
                          value.flushQueue(true);
                        },
                        alignment: AlignmentDirectional.center,
                        icon: const Icon(Icons.close, size: 30,),
                      )
                    ],
                  ),
                ),
              ):
              const SizedBox()
              )
            ),
            onWillPop: () async {
              value.setTooltipStatus(true);
              if(value.getHeightOfBottomSheet != MediaQuery.of(context).size.height){
                showSnackbar(context, 'Please close the player first!');
              }
              await Future.delayed(const Duration(seconds: 2));
              value.setTooltipStatus(false);
              return (!value.bottomPlayerVisibilityStatus);
            }
        );
      },
    );
  }
}