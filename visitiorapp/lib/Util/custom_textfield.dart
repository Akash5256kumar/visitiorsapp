// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class CustomTextFiled extends StatelessWidget {
   CustomTextFiled(
      {super.key, required this.prefixWidget, required this.hintText,required this.controller,this.inputType,this.onChange,this.maxLength});
  TextEditingController  controller = TextEditingController();
  final Widget prefixWidget;
  final String hintText;
  final TextInputType? inputType ;
  final ValueChanged<String>? onChange;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChange,
    maxLength: maxLength,
      cursorColor: Colors.grey,
      controller: controller,
      keyboardType: inputType ?? TextInputType.text,
      autocorrect: true,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixWidget,
        hintStyle: TextStyle(color: Colors.grey.withOpacity(0.6)),
        filled: false,
        fillColor: Colors.white,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 2),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 2),
        ),
      ),
    );
  }
}
