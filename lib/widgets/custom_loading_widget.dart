import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomLoadingWidget extends StatelessWidget {
  const CustomLoadingWidget({super.key, this.size=35});
final double size;

  @override
  Widget build(BuildContext context) {
    return  LoadingAnimationWidget.fourRotatingDots(color: Colors.deepOrange, size: size);
  }
}