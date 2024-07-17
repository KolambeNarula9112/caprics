import 'package:flutter/material.dart';

import 'common_widgets.dart';

class ChapterProgress extends StatefulWidget {
  const ChapterProgress({Key? key}) : super(key: key);

  @override
  State<ChapterProgress> createState() => _ChapterProgressState();
}

class _ChapterProgressState extends State<ChapterProgress> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFB),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          commonAppBar('Pre - Primary Progress'),
          //carousel
          Expanded(
            child: ListView.builder(
              itemCount: 20,
              shrinkWrap: true,
              itemBuilder: (context, index){
                return ExpansionTile(
                  title: Text('Tile $index'),
                  subtitle: const Text('Custom expansion arrow icon'),
                  // trailing: Icon(
                  //   _customTileExpanded
                  //       ? Icons.arrow_drop_down_circle
                  //       : Icons.arrow_drop_down,
                  // ),
                  children: const <Widget>[
                    ListTile(title: Text('This is tile number 2')),
                  ],
                  onExpansionChanged: (bool expanded) {
                    // setState(() => _customTileExpanded = expanded);
                  },
                // ),
                );
              }
            ),
          ),
          // ExpansionPanelList(
          //     children: List.generate(10, (index) {
          //       return ExpansionPanel(
          //         headerBuilder: (context, b){
          //           return Container();
          //         },
          //         body: Container()
          //       );
          //     })
          //   ),
          ],
      ),
    );
  }
}
