import 'package:flutter/material.dart';
import 'package:newflutter/services/navigation/navigation.dart';
import 'package:newflutter/shared/widgets/custom_button.dart';
 import 'package:newflutter/shared/widgets/custom_text_field.dart';

import '../../../core/const/app_consts.dart';
import '../../../shared/widgets/custom_pawword_text_field.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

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
                'إنشاء حساب',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: usernameController,
                hintText: 'اسم المستخدم',
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: emailController,
                hintText: 'البريد الإلكتروني',
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: emailController,
                hintText: 'رقم الهوية',
                maxLines: 10,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: emailController,
                hintText: 'رقم الجوال',
                maxLines: 10,
              ),
              const SizedBox(height: 24),
              CustomElevatedButton(
                onTap: () {
                  // Handle registration logic here
                },
                buttonText: 'إنشاء حساب',
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  AppNavigation.navigateReplacement(LoginScreen());
                },
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                        fontFamily: AppConstants.fontFamily,
                        fontWeight: FontWeight.w700),
                    text: 'لديك حساب بالفعل؟ ',
                    children: [
                      TextSpan(
                        text: 'تسجيل الدخول',
                        style: TextStyle(
                          fontFamily: AppConstants.fontFamily,
                          color: Colors.green,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
