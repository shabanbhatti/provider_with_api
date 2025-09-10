import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider_with_api/services/Shared%20pref%20service/shared_pref_service.dart';
import 'package:provider_with_api/view/home%20page/home_page.dart';
import 'package:provider_with_api/view/login%20page/login_page.dart';

class DecidePage extends StatefulWidget {
  const DecidePage({super.key});
static const pageName= 'Decide_page';
  @override
  State<DecidePage> createState() => _DecidePageState();
}

class _DecidePageState extends State<DecidePage> {

@override
  void initState() {
    super.initState();
   decide();
  }

  void decide()async{

var isLogged= await SharedPrefService.getBool(SharedPrefService.loggedKey);

if (mounted) {
  if (isLogged) {
  GoRouter.of(context).pushNamed(HomePage.pageName);
}else{
  GoRouter.of(context).pushNamed(LoginPage.pageName);
}
}

  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SizedBox());
  }
}