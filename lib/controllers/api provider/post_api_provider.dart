import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider_with_api/models/post_api_model.dart';
import 'package:provider_with_api/services/api%20service/api_services.dart';


class PostApiProvider extends ChangeNotifier {
  
ApiServices apiServices= ApiServices();


List<PostModel>? dataList;
bool isLoadingState= false;
bool isError= false;
String error='';


Future<void> getData()async{
isLoadingState=true;

notifyListeners();
try {
  
var data= await apiServices.getData();
dataList=[...data];
isLoadingState=false;
notifyListeners();

}  on SocketException {
  isError= true;
  error= 'No internet connection';
} catch (e) {
   isError= true;
  error= 'No internet connection';
}


}




}