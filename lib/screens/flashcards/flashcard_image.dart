import 'package:flutter/material.dart';

class FlashcardImage extends StatelessWidget {
  const FlashcardImage({Key? key, required this.imageUrl}) : super(key: key);
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.network(
        imageUrl,
        errorBuilder: (context, object, stackTrace ){
          return const Text('Image not Found!!!', style: TextStyle(color: Colors.white));
        },
      ),
    );
  }
}
