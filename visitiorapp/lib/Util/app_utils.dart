import 'package:flutter/material.dart';

class AppUtils{
 static void showCustomSnackBar({ required BuildContext context,required String message, Color? textColor,Color? backGroundColor}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor:backGroundColor ,
      content: Text(message,style: TextStyle(color:textColor ),),
      duration: const Duration(seconds: 2), // Adjust as needed
    ),
  );
}

static void closeKeyboard(BuildContext context) {
  FocusScope.of(context).unfocus();

}
}