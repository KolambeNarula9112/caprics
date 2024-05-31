import 'package:caprics/colors/colors.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class ControlButtons extends StatefulWidget {
  final String sourceUrl;

  const ControlButtons({required this.sourceUrl, Key? key}) : super(key: key);

  @override
  State<ControlButtons> createState() => _ControlButtonsState();
}

class _ControlButtonsState extends State<ControlButtons> with TickerProviderStateMixin {
  late AnimationController controller;
  AudioPlayer player = AudioPlayer();
  int totalLength = 1, currentPosition =0 ;

  @override
  void initState() {
    super.initState();
    debugPrint('!@#!@# init');
    player.setAudioSource(AudioSource.uri(
        Uri.parse(widget.sourceUrl))).then((value) {
      // debugPrint('len ${player.duration!.inMilliseconds}');
      totalLength = player.duration?.inMilliseconds ?? 1;
      currentPosition = player.currentIndex ?? 0;
      player.positionStream.listen((position) {
        debugPrint('!@#!@# position $currentPosition total length $totalLength');
        if (position.inMilliseconds > 0 && position.inMilliseconds < totalLength) {
          setState(() {
            currentPosition = position.inMilliseconds;
            debugPrint('!@#!@# position $currentPosition');
          });
        }
      });
      controller = AnimationController(
        vsync: this,
        duration: Duration(milliseconds: player.duration!.inMilliseconds),
      );
    });


  }

  @override
  void dispose() {
    player.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Opens volume slider dialog
            // StreamBuilder<double>(
            //     stream: player.volumeStream,
            //     builder: (context, snapshot) {
            //       var playerVolume = snapshot.data;
            //       debugPrint('player volume: $playerVolume');
            //       if(playerVolume == 1 || playerVolume! > 0.5) {
            //         return IconButton(
            //             onPressed: (){
            //             },
            //             icon: const Icon(Icons.volume_up));
            //       } else if(playerVolume == 0.5 || playerVolume > 0.0) {
            //         return const Icon(Icons.volume_down_alt);
            //       } else {
            //         return const Icon(Icons.volume_off);
            //       }
            //     }
            // ),
            StreamBuilder<PlayerState>(
              stream: player.playerStateStream,
              builder: (context, snapshot) {
                final playerState = snapshot.data;
                final processingState = playerState?.processingState;
                final playing = playerState?.playing;
                if (processingState == ProcessingState.loading ||
                    processingState == ProcessingState.buffering) {
                  return Container(
                    margin: const EdgeInsets.all(8.0),
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator(color: appColorYellow,),
                  );
                } else if (playing != true) {
                  return IconButton(
                    icon: const Icon(Icons.play_arrow),
                    iconSize: 40,
                    onPressed: player.play,
                  );
                } else if (processingState != ProcessingState.completed) {
                  return IconButton(
                    icon: const Icon(Icons.pause),
                    iconSize: 40,
                    onPressed: player.pause,
                  );
                } else {
                  return IconButton(
                    icon: const Icon(Icons.replay),
                    iconSize: 40,
                    onPressed: () => player.seek(Duration.zero),
                  );
                }
              },
            ),
            Flexible(
              child: LinearProgressIndicator(
                value: currentPosition/totalLength,
                backgroundColor: Colors.grey,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
              ),
            ),
            // StreamBuilder<double>(
            //   stream: player.speedStream,
            //   builder: (context, snapshot) => IconButton(
            //     icon: Text("${snapshot.data?.toStringAsFixed(1)}x",
            //         style: const TextStyle(fontWeight: FontWeight.bold)),
            //     onPressed: () {
            //     },
            //   ),
            // ),
          ],
        ),
      ],
    );
  }
}