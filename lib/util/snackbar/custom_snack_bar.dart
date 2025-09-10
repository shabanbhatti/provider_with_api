import 'package:flutter/material.dart';
import 'package:provider_with_api/util/global_keys.dart';

void showCustomSnackBar(
  String title, {
  Color? color = Colors.green,
  Duration? duration = const Duration(seconds: 1),
}) {
  scaffoldMessengerKey.currentState!.showSnackBar(
    SnackBar(
      margin: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      content: Text(title),
      duration: duration!,

      behavior: SnackBarBehavior.floating,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: color,
    ),
  );
}
