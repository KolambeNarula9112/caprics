// import 'package:caprics/models/mediaModels/dashboard_content_model.dart';
// import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:youtube_player_flutter/youtube_player_flutter.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';
//
// class YoutubePlayerWidget extends StatefulWidget {
//   const YoutubePlayerWidget({super.key});
//
//   @override
//   State<YoutubePlayerWidget> createState() => _YoutubePlayerWidgetState();
// }
//
// class _YoutubePlayerWidgetState extends State<YoutubePlayerWidget> {
//
//   late YoutubePlayerController controller;
//   late FloatingPlayerWidgetProvider provider;
//   late DashboardContentModel currentDashboardContentModel;
//
//   @override
//   void initState() {
//     super.initState();
//     provider = Provider.of<FloatingPlayerWidgetProvider>(context, listen: false);
//     currentDashboardContentModel = provider.contentQueueGetter[0];
//     debugPrint('in youtube player: ${currentDashboardContentModel.contentUrl}');
//     controller = YoutubePlayerController(
//       initialVideoId: YoutubePlayer.convertUrlToId(currentDashboardContentModel.contentUrl?? '')!,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return YoutubePlayer(
//       controller: controller,
//     );
//       YoutubePlayerBuilder(
//         player: YoutubePlayer(controller: controller),
//         builder: (context, player) {
//           return Column(
//             children: [
//               player
//             ],
//           );
//         }
//     );
//   }
// }
