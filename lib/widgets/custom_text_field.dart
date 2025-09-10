import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.controller, required this.title, this.isObscure=false});
final TextEditingController controller;
final String title;
final bool isObscure;
  @override
  Widget build(BuildContext context) {
    return TextField(
      
                  controller: controller,
                  obscureText:isObscure ,
                decoration: InputDecoration(
                  label: Text(title),
                  
                ),
                );
  }
}