import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_with_api/controllers/api%20provider/post_api_provider.dart';
import 'package:provider_with_api/controllers/auth%20provider/auth_provider.dart';
import 'package:provider_with_api/routes/routes.dart';
import 'package:provider_with_api/util/global_keys.dart';



void main(){
  runApp(MultiProvider(
    providers: [ChangeNotifierProvider(create: (context) => AuthProvider(),),
    ChangeNotifierProvider(create: (context) => PostApiProvider(),)
    ],
    child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
       routerConfig: goRouter,
      scaffoldMessengerKey: scaffoldMessengerKey,
    
    );
  }
}