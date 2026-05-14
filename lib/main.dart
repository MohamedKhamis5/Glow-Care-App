import 'package:flutter/material.dart';
import 'package:glow_care/features/auth/presentation%20layer/screen/splash.dart';

void main() {
  runApp( Glow_Care());
}

class Glow_Care extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       home: SplashScreen(),
    );
  }
}
      