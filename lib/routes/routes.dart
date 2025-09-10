import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:provider_with_api/view/decide%20page/decide_page.dart';
import 'package:provider_with_api/view/home%20page/home_page.dart';
import 'package:provider_with_api/view/intro%20page/intro_page.dart';
import 'package:provider_with_api/view/login%20page/login_page.dart';

GoRouter goRouter = GoRouter(
  initialLocation: '/intro',
  
  routes: [
    GoRoute(
      name: IntroPage.pageName,
      path: '/intro',
      pageBuilder: (context, state) => CupertinoPage(child: const IntroPage()),
    ),

 GoRoute(
      name: DecidePage.pageName,
      path: '/decide',
      pageBuilder: (context, state) => CupertinoPage(child: const DecidePage()),
    ),


    GoRoute(
      name: LoginPage.pageName,
      path: '/login',
      pageBuilder: (context, state) => CupertinoPage(child: const LoginPage()),
    ),

    GoRoute(
      name: HomePage.pageName,
      path: '/home',
      pageBuilder: (context, state) => CupertinoPage(child: const HomePage()),
    ),
  ],
);
