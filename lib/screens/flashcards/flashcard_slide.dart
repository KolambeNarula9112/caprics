import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:caprics/stateManagementProviders/media/flashcard_provider.dart';

class FlashcardSlide extends StatefulWidget {
  const FlashcardSlide({Key? key,required this.flashcardId, required this.frontImg, required this.backImg, required this.isFlipped}) : super(key: key);
  final int flashcardId;
  final String frontImg;
  final String backImg;
  final bool isFlipped;

  @override
  State<FlashcardSlide> createState() => _FlashcardSlideState();
}

class _FlashcardSlideState extends State<FlashcardSlide> with SingleTickerProviderStateMixin {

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
      begin: widget.isFlipped ? 1 : 0,
      end: widget.isFlipped ? 0 : 1,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flip(){
    final provider = context.read<FlashcardProvider>();
    if (provider.isCurrentFlashcardFlipped??false){
      _controller.reverse();
    } else {
      _controller.forward();
    }
    provider.toggleFlip();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FlashcardProvider>();
    return GestureDetector(
      onTap: _flip,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final showFront = _animation.value < 0.5;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(_animation.value * 3.14),
            child:
            showFront
                ?
            SizedBox(
                width: 300,
                height: 200,
                child: Center(child: Image.network(widget.frontImg),
              ),
            )
                :
            Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..rotateY(3.14),
              child: SizedBox(
                width: 300,
                height: 200,
                child: Center(child: Image.network(widget.backImg),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
