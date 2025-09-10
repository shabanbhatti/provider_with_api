import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider_with_api/services/Shared%20pref%20service/shared_pref_service.dart';
import 'package:provider_with_api/util/dialog%20boxes/loading_dialog.dart';
import 'package:provider_with_api/util/snackbar/custom_snack_bar.dart';
import 'package:provider_with_api/view/home%20page/home_page.dart';

class AuthProvider extends ChangeNotifier {
  

Future<void> login(TextEditingController emailController, TextEditingController passwordController, BuildContext context )async{

if (emailController.text.isNotEmpty&& passwordController.text.isNotEmpty) {
   loadingDialog(context, title: 'Signing you in...');

 Future.delayed(const Duration(seconds: 5),()async {
  Navigator.pop(context);
await SharedPrefService.setBool(SharedPrefService.loggedKey, true);
   
GoRouter.of(context).pushNamed(HomePage.pageName);
showCustomSnackBar('Login successfully', );

},);
}else{
showCustomSnackBar('Please fill the text fields', color: Colors.red);
}


}




}