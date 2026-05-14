
import 'package:flutter/material.dart';

class Sizedbo_br extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return   SizedBox(
            height: 25,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Divider(thickness: 1,height: 2,),
                Container(
                  // alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  color: Colors.white ,
                  child: Text('أو سجل عبر',style: TextStyle(fontSize: 15,fontWeight: FontWeight.w600),),
                )
              ],
            ),
          

    );
  
    
  }
}