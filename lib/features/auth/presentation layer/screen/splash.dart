import 'dart:async';
import 'package:flutter/material.dart';
import 'package:glow_care/features/auth/presentation%20layer/screen/sign_in.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // مدة ظهور الاسبلاش
    Timer(const Duration(seconds: 3), () {

      // الانتقال لصفحة اللوجين
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const sign_in(),
        ),
      );

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6EFEB),

      body: SafeArea(
        child: Column(
          children: [

            const Spacer(),

            // اللوجو والنص
            Center(
              child: Column(
                children: [

                  Stack(
                    alignment: Alignment.center,
                    children: [

                      // الدائرة الخلفية
                      Container(
                        width: 170,
                        height: 170,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          shape: BoxShape.circle,
                        ),
                      ),

                      // اللوجو
                      Container(
                        width: 140,
                        height: 140,
                        padding: const EdgeInsets.all(10),
                        color: Colors.white.withOpacity(0.7),
                        child: Image.asset(
                          "assets/images/logo.png",
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Glow Care",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xffB08D8B),
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "PURE RADIANCE & SELF-CARE",
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 4,
                      color: Color(0xffA99592),
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // الجزء السفلي
            Padding(
              padding: const EdgeInsets.only(bottom: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Container(
                    width: 45,
                    height: 1,
                    color: const Color(0xffD5C2BF),
                  ),

                  const SizedBox(width: 10),

                  const Icon(
                    Icons.spa_outlined,
                    size: 18,
                    color: Color(0xffC0A29E),
                  ),

                  const SizedBox(width: 10),

                  Container(
                    width: 45,
                    height: 1,
                    color: const Color(0xffD5C2BF),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}