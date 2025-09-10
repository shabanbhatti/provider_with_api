import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';


void loadingDialog(BuildContext context, {required String title ,Color? color= Colors.white}  ){

showCupertinoDialog(context: context, builder: (context) {
  
  return AlertDialog(
    backgroundColor: color,
title: Wrap(
  alignment: WrapAlignment.center,
  children: [
    LoadingAnimationWidget.fourRotatingDots(color: Colors.deepOrange, size: 35)
  ],
),

content: Wrap(
  alignment: WrapAlignment.center,
  children: [
    Text(title)
  ],
),
  );
},);




}