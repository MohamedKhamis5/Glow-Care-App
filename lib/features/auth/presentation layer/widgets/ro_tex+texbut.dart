import 'package:flutter/material.dart';



class RoTextexbut extends StatelessWidget {
  final String tex;
  final String btex;
  const RoTextexbut({super.key,required this.tex,required this.btex});
  @override
  Widget build(BuildContext context) {
    return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                TextButton(
                  onPressed: (){
                    // Navigator.push(context, MaterialPageRoute(builder:(context) => Registraition()));
                    },
                  child: 
                    Text(btex,style:TextStyle(color: Color(0xFFEA4335))) ,),
                    Text(tex,style: TextStyle(color: Colors.grey),),
                 
                ],

              
    );
    
  }
}