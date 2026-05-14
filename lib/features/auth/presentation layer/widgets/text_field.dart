import 'package:flutter/material.dart';

class Textfieldwidget extends StatelessWidget {
  final TextEditingController controller;
  final String hinttext;
  final bool pass;

  const Textfieldwidget({
    super.key,
    required this.controller,
    required this.hinttext,
    required this.pass,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: pass,
      obscuringCharacter: '•',
      decoration: InputDecoration(
        suffixIcon: Visibility(
          visible: pass,
          child: Icon(Icons.remove_red_eye_outlined),
        ),
        hintText: hinttext,
        filled: true,
        fillColor: Color(0xFFF9FAFA),
        hintStyle: TextStyle(color: Colors.grey),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.circular(5),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blueGrey),
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }
}