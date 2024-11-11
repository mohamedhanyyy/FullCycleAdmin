import 'package:flutter/material.dart';
import 'package:newflutter/shared/widgets/custom_button.dart';
import 'package:newflutter/shared/widgets/custom_pawword_text_field.dart';
import 'package:newflutter/shared/widgets/custom_text_field.dart';

import '../../../core/const/app_consts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 100),
              Image.asset('assets/images/logo.png', height: 80),
              const SizedBox(height: 16),
              const Text(
                'تسجيل الدخول',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: nameController,
                hintText: 'اسم المستخدم',
              ),
              const SizedBox(height: 16),
              CustomPasswordTextField(
                controller: passwordController,
                hintText: 'كلمة المرور',
              ),
              const SizedBox(height: 24),
              CustomElevatedButton(
                onTap: () {},
                buttonText: 'تسجيل الدخول',
              ),
              const SizedBox(height: 16),
              GestureDetector(
                  onTap: () {},
                  child: RichText(
                    text: const TextSpan(
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                            fontFamily: AppConstants.fontFamily,
                            fontWeight: FontWeight.w700),
                        text: 'ليس لديك حساب؟ ',
                        children: [
                          TextSpan(
                            text: 'انشاء حساب',
                            style: TextStyle(
                              fontFamily: AppConstants.fontFamily,
                                color: Colors.green,
                                fontSize: 12,
                                fontWeight: FontWeight.w500),
                          ),
                        ]),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
