import 'package:caprics/helperFunctions/get_color_from_hex_string.dart';
import 'package:caprics/utility/constants.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

getCategoryWidget(String id, categories) {
  for (int i = 0; i < categories.length; i++) {
    if (categories[i].id == id) {
      return Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            color: getColorFromHexString(categories[i].colorCode)),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(2),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.network(
                  categories[i].logo.contains('s3')?
                  categories[i].logo:
                  Constants.capricsUploadsAPI + categories[i].logo,
                  fit: BoxFit.cover,
                  height: 15,
                ),
              ),
            ),
            const SizedBox(
              width: 3,
            ),
            Text(
              categories[i].name,
              style: setTextStyle(10, FontWeight.w500),
            ),
            const SizedBox(
              width: 5,
            )
          ],
        ),
      );
    }
  }
  return const SizedBox.shrink();
}