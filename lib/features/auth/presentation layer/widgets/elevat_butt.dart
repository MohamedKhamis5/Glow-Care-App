import 'package:flutter/material.dart';

class Bottonwidget extends StatelessWidget{
  final String tex;
 final Color color;
 final Color fcolor;
 final void Function()? onPressed;
  const Bottonwidget({super.key,required this.tex,required this.color,required this.fcolor,this.onPressed});
  @override
   Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed, style: ElevatedButton.styleFrom(
            backgroundColor: color,
            shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(5))

          ),
          child: 
          Text(tex,style: TextStyle(color: fcolor),)
          );
  }
}