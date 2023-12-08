import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';

class LessonPlanData extends StatefulWidget {
  final dynamic title, color, icon, image, code;
  const LessonPlanData(
      {required this.title,
      required this.icon,
      required this.color,
      this.image = false,
      this.code = false,
      super.key});

  @override
  State<LessonPlanData> createState() => _LessonPlanDataState();
}

class _LessonPlanDataState extends State<LessonPlanData> {
  final GlobalKey _containerKey = GlobalKey();
  late dynamic title, color, icon, image, code, positionFromRight = 0.0;
  final String dummyText =
      'Lorem ipsum dolor sit amet consectetur. Vel et dui id orci vehi donec vehicula placerat tortor. Eu fames adipiscing praesent at. Nullam malesuada pellentesque enim malesuada scelerisque diam aliquam. Elementum id elementum odio venenatis sed amet.Lorem ipsum dolor sit amet consectetur lam malesuada pellentesque enim.';

  @override
  void initState() {
    super.initState();
    title = widget.title;
    icon = widget.icon;
    color = widget.color;
    image = widget.image;
    code = widget.code;
    WidgetsBinding.instance.addPostFrameCallback((_) => getWidth());
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          decoration: BoxDecoration(shape: BoxShape.circle, color: color),
          padding: const EdgeInsets.all(5),
          child: ImageIcon(
            AssetImage(icon),
            color: Colors.white,
          ),
        ),
        Expanded(
          child: Column(
            children: [
              const SizedBox(
                height: 3,
              ),
              IntrinsicHeight(
                child: Row(
                  children: [
                    const VerticalDivider(),
                    Text(
                      title,
                      style: setTextStyle(
                          15, FontWeight.w400, Colors.black.withOpacity(0.38)),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            offset: const Offset(1.0, 0),
                            blurRadius: 1,
                            spreadRadius: 2)
                      ]),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      code
                          ? Container(
                              decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(4)),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 20),
                              child: Image.asset(
                                'assets/images/sumCode.png',
                                fit: BoxFit.fill,
                              ),
                            )
                          : IntrinsicHeight(
                              child: Row(
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(100),
                                            bottomLeft: Radius.circular(100)),
                                        border:
                                            Border.all(color: color, width: 2)),
                                  ),
                                  Flexible(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 20),
                                      child: image
                                          ? Align(
                                              alignment: Alignment.center,
                                              child: Image.asset(
                                                'assets/images/course.png',
                                                fit: BoxFit.fill,
                                                height: 150,
                                              ))
                                          : Text(
                                              dummyText,
                                              style: setTextStyle(
                                                  12, FontWeight.w400),
                                              softWrap: true,
                                              textAlign: TextAlign.justify,
                                              // maxLines: 4,
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                      Positioned(
                        top: -15,
                        right: 0,
                        child: Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              key: _containerKey,
                              decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(6))),
                              alignment: AlignmentDirectional.centerEnd,
                              padding: const EdgeInsets.all(4),
                              child: Text(
                                "tax.nam",
                                style: setTextStyle(
                                    11.5, FontWeight.w400, Colors.white),
                              ),
                            ),
                            Positioned(
                              right: positionFromRight,
                              child: Container(
                                decoration: BoxDecoration(
                                    color: color, shape: BoxShape.circle),
                                padding: const EdgeInsets.all(8),
                                child: const ImageIcon(
                                  AssetImage('assets/icons/flashbulbOn.png'),
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  getWidth() {
    final textWidth = _containerKey.currentContext?.size?.width;
    setState(() {
      positionFromRight = textWidth! - 5;
    });
  }
}
