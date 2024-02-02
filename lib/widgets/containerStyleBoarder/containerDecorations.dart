import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
// const Color color = Color.fromRGBO(255, 195, 39, 1);
containerWithBgBoader(context,{fontColor = Colors.orange}){
  return  BoxDecoration(
  borderRadius: const BorderRadius.all(Radius.circular(50)),
  color: fontColor
  );
}
containerWithYellowBg(){
  return BoxDecoration(
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      color:appColorYellow.withOpacity(.30)
  );
}

containerBoader({radius = 10.0}){
  return  BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(radius)),
      border: Border.all(color: Colors.grey),
  );
}

profileCircleItem({image}){
  return Container(
      padding: const EdgeInsets.all(5),
      decoration:BoxDecoration(
          shape: BoxShape.circle,
          color: appColorYellow.withOpacity(.30)
      ),
      child:Image.asset(image,height: 20)
  );
}
indicatorTabs(){
  return Container(
    width: 3,
    height: 22,
    decoration: BoxDecoration(
      borderRadius: const BorderRadius.only(
          topRight: Radius.circular(14),
          bottomRight: Radius.circular(14)
      ),
      color: appColorYellow,
    ),
  );
}
indicatorWithTitle({title}){
  return  Row(
    children: [
      indicatorTabs(),
      const SizedBox(width: 10,),
      Text(title,style: setTextStyle(10, FontWeight.w600),),
    ],
  );
}