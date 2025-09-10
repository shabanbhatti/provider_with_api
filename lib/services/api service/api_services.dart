import 'dart:convert';

import 'package:provider_with_api/models/post_api_model.dart';
import 'package:http/http.dart' as http;
class ApiServices {
  
String url= 'https://jsonplaceholder.typicode.com';

String baseUrl = '/posts';

String get apiUrl=> url+baseUrl;

  

Future<List<PostModel>> getData()async{

var responce= await http.get(Uri.parse(apiUrl));

List decode= jsonDecode(responce.body);

if (responce.statusCode==200|| responce.statusCode==201) {
  return decode.map((e) => PostModel.fromJson(e),).toList();
}else{
  return throw Exception('ERROR');
}

}


}