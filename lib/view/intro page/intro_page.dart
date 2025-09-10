import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider_with_api/util/constant_imgs.dart';
import 'package:provider_with_api/view/decide%20page/decide_page.dart';
import 'package:provider_with_api/view/login%20page/login_page.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});
static const pageName= 'intro_page';
  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> with SingleTickerProviderStateMixin {

late AnimationController animationController;

late Animation<double> rotation;


@override
  void initState() {
    super.initState();
    animationController= AnimationController(vsync: this, duration: const Duration(seconds: 1));

rotation= Tween<double>(begin: 0.0, end: 2).animate(animationController);

animationController.forward();

      Future.delayed(const Duration(seconds: 3),() {
        if (mounted) {
          GoRouter.of(context).pushNamed(DecidePage.pageName);
        }

      },);
    
  }


  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Center(
        child: RotationTransition(
          turns: rotation,
          child: Image.asset(appLogo, height: 100,fit: BoxFit.fitHeight,)),
      ),
    );
  }
}