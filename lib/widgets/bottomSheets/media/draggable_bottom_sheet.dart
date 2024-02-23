import 'package:caprics/stateManagementProviders/profile/floating_player_widget_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DraggableBottomSheet extends StatefulWidget {
  const DraggableBottomSheet({super.key});

  @override
  DraggableBottomSheetState createState() => DraggableBottomSheetState();
}

class DraggableBottomSheetState extends State<DraggableBottomSheet> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<FloatingPlayerWidgetProvider>(
      builder: (context, value, child) {
        return GestureDetector(
          onTap: () {
            value.setHeightOfBottomSheet(value.getHeightOfBottomSheet == 60? MediaQuery.of(context).size.height :60);
          },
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
            child: const SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Center(
                      child: Icon(
                        Icons.drag_handle,
                        size: 30,
                      ),
                    ),
                  ),
                  ListTile(title: Text('Option 1')),
                  ListTile(title: Text('Option 2')),
                  ListTile(title: Text('Option 3')),
                  ListTile(title: Text('Option 4')),
                  ListTile(title: Text('Option 5')),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}