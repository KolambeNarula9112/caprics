import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';

class FlashcardSlide extends StatefulWidget {
  FlashcardSlide({
    Key? key,
    required this.frontImg,
    this.backImg,
    required this.isFlipped,
    // required this.flipFlashcard
  }) : super(key: key);
  final String frontImg;
  final String? backImg;
  bool isFlipped;
  // final VoidCallback flipFlashcard;

  @override
  State<FlashcardSlide> createState() => FlashcardSlideState();
}

class FlashcardSlideState extends State<FlashcardSlide> with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500)
    );
    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_controller);
    if (widget.isFlipped){
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant FlashcardSlide oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isFlipped != oldWidget.isFlipped) {
      if (widget.isFlipped) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  void flip(){
    final provider = context.read<FlashcardProvider>();
    if (provider.isCurrentFlashcardFlipped??false){
      _controller.reverse();
    } else {
      _controller.forward();
    }
    provider.toggleFlip();
    widget.isFlipped = provider.isFlipped[provider.flashcardIndex!];
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FlashcardProvider>();
    return GestureDetector(
      onTap: flip,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final showFront = _animation.value < 0.5;
          if(widget.backImg == null){
            return
              // SizedBox(
              // width: 300,
              // height: 200,
              // child: Center(child:
              Image.network(
                widget.frontImg,
                errorBuilder: (context, obj, stacktrace){
                    return const FlutterLogo(size: 100);
                },
              )
              // ),
            // )
              ;
          }
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(_animation.value * 3.14),
            child:
            showFront
                ?
            // SizedBox(
            //     width: 300,
            //     height: 200,
            //     child: Center(child:
                Image.network(
                  widget.frontImg,
                  errorBuilder: (context, obj, stacktrace){
                    return const FlutterLogo();
                  },
                )
            //   ),
            // )
                :
            Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..rotateY(3.14),
              child:
              // SizedBox(
              //   width: 300,
              //   height: 200,
              //   child: Center(child:
                Image.network(
                  widget.backImg!,
                  errorBuilder: (context, obj, stacktrace){
                    return const FlutterLogo(size: 500);
                  },
                ),
              //   ),
              // ),
            ),
          );
        },
      ),
    );
  }
}
