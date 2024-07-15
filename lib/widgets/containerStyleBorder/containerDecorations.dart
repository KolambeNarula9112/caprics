import 'package:caprics/colors/colors.dart';
import 'package:caprics/widgets/text_style_widgets.dart';
import 'package:flutter/material.dart';
// const Color color = Color.fromRGBO(255, 195, 39, 1);
containerWithBgBoader(context,{fontColor = Colors.orange,radius = 50.0}){
  return  BoxDecoration(
  borderRadius:  BorderRadius.all(Radius.circular(radius)),
  color: fontColor
  );
}
containerWithYellowBg(){
  return BoxDecoration(
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      color:appColorYellow.withOpacity(.30)
  );
}

containerBorder({radius = 10.0}){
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

SizedBox vGap(double k) => SizedBox(height: k);
SizedBox hGap(double k) => SizedBox(width: k);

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

addButtonWithCenter({context}){
  return Container(
    padding: const EdgeInsets.only(left: 5,right: 5,top: 8,bottom: 8),
    width: MediaQuery.of(context).size.width*.45,
    decoration:containerWithBgBoader(context,fontColor: appColorYellow),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('+',style: setTextStyle(20, FontWeight.w500),),
        Text(' Add New',style: setTextStyle(15, FontWeight.w600),)
      ],
    ),

  );
}
addButtonWithCenterRight(context){
  return Container(
    padding: const EdgeInsets.only(left: 5,right: 5),
    width: MediaQuery.of(context).size.width*.20,
    decoration:containerWithBgBoader(context,fontColor: appColorYellow),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text('+',style: setTextStyle(20, FontWeight.w500),),
        Text('Add',style: setTextStyle(15, FontWeight.w500),)
      ],
    ),

  );
}