import 'package:flutter/material.dart';
import 'package:pod_player/pod_player.dart';

class FlashcardVideo extends StatefulWidget {
  const FlashcardVideo({Key? key, required this.videoUrl}) : super(key: key);
  final String videoUrl;

  @override
  State<FlashcardVideo> createState() => _FlashcardVideoState();
}

class _FlashcardVideoState extends State<FlashcardVideo> {

  late final VideoPlayerController _controller;

  @override
  void initState() {
    // TODO: implement initState
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));
    _controller.initialize().then((value) {
      setState(() {});
    });

    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
  }

  final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding : const EdgeInsets.all(10),
          child: AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller,),
          ),
        ),
        ValueListenableBuilder<bool>(
          valueListenable: isPlaying,
          builder: (context, videoPlaying, _){
            if(!_controller.value.isInitialized){
              return const CircularProgressIndicator(color: Colors.white,);
            }
            return IconButton(
              onPressed: (){
                if (_controller.value.isPlaying){
                  _controller.pause();
                  isPlaying.value = false;
                } else{
                  _controller.play();
                  isPlaying.value = true;
                }
              },
              icon: Icon(
                videoPlaying
                    ? Icons.pause
                    : Icons.play_arrow,
                color: Colors.black,
              ),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white
              ),
            );
          }
        )

      ],
    );
  }
}
