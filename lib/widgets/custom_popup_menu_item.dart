import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

const double kCustomPopupMenuItemHeight = 15;
class CustomPopupMenuItem extends PopupMenuEntry {
  final dynamic value;
  final int index, length;
  final VoidCallback onTap;

  const CustomPopupMenuItem(this.value,{required this.onTap, required this.index, required this.length, super.key});

  @override
  double get height => kCustomPopupMenuItemHeight;

  @override
  bool represents(value) {
    return this.value == value;
  }

  @override
  State<StatefulWidget> createState() {
    return _CustomPopupMenuItemState();
  }
}

class _CustomPopupMenuItemState extends State<CustomPopupMenuItem> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
            onTap: widget.onTap,
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: Text(widget.value, style: setTextStyle(15, FontWeight.w400),),
                ),
              ],
            )
        ),
        if(widget.index != widget.length-1)
          const Divider(height: 0,)
      ],
    );
  }
}