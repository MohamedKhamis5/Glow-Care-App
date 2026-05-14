import 'package:flutter/material.dart';
import 'package:glow_care/features/auth/presentation%20layer/screen/home.dart';
import 'package:glow_care/features/auth/presentation%20layer/widgets/ro_tex+texbut.dart';
import 'package:glow_care/features/auth/presentation%20layer/widgets/sizedbox_br.dart';
import 'package:glow_care/features/auth/presentation%20layer/widgets/text_field.dart';

class sign_in extends StatefulWidget {
  const sign_in({super.key});

  @override
  State<sign_in> createState() => _SignInState();
}

class _SignInState extends State<sign_in> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F0),
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                // ── Logo ──
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.07),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Image.asset(
                          "assets/images/logo.png",
                          fit: BoxFit.contain,
                        ),
                  ),
                ),

                const SizedBox(height: 24),

                // ── Title ──
                const Text(
                  'تسجيل الدخول',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2C1A1A),
                  ),
                ),

                const SizedBox(height: 8),

                // ── Subtitle ──
                const Text(
                  'أهلاً بك مجدداً في عالم العناية والجمال',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF9A7A7A),
                  ),
                ),

                const SizedBox(height: 36),

                // ── Email Field ──
                Textfieldwidget(
                  controller: _emailController,
                  hinttext: "البريد الإلكتروني",
                  pass: false,
                ),

                const SizedBox(height: 14),

                // ── Password Field ──
                Textfieldwidget(
                  controller: _passController,
                  hinttext: "كلمة المرور",
                  pass: true,
                ),

                // ── Forgot Password ──
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {
                      // Navigator.push(...)
                    },
                    child: const Text(
                      'نسيت كلمة المرور؟',
                      style: TextStyle(
                        color: Color(0xFFB5606A), // وردي زي الصورة
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ── Login Button ──
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                      );
                      final email = _emailController.text.trim();
                      final pass = _passController.text.trim();
                      // أضف logic هنا
                    },
                    icon: const Icon(Icons.arrow_back_rounded, size: 20),
                    label: const Text(
                      'تسجيل الدخول',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC97A84),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ── Divider ──
                Sizedbo_br(),

                const SizedBox(height: 20),

                // ── Social Buttons ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialBtn('iOS'),
                    const SizedBox(width: 16),
                    _socialBtn('G', isGoogle: true),
                  ],
                ),

                const SizedBox(height: 32),

                // ── Sign Up ──
                RoTextexbut(
                  tex: 'ليس لديك حساب؟ ',
                  btex: 'إنشاء حساب جديد',
                ),

                const SizedBox(height: 16),

                // ── Footer ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _footerLink('سياسة الخصوصية'),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text('•',
                          style: TextStyle(color: Colors.grey.shade400)),
                    ),
                    _footerLink('الشروط والأحكام'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialBtn(String label, {bool isGoogle = false}) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 70,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: isGoogle ? 18 : 15,
              fontWeight: FontWeight.w700,
              color: isGoogle
                  ? const Color(0xFFEA4335)
                  : const Color(0xFF1A1A1A),
            ),
          ),
        ),
      ),
    );
  }

  Widget _footerLink(String text) {
    return GestureDetector(
      onTap: () {},
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          color: Color(0xFF9A7A7A),
          decoration: TextDecoration.underline,
          decorationColor: Color(0xFF9A7A7A),
        ),
      ),
    );
  }
}