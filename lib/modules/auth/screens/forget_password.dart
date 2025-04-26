import 'package:flutter/material.dart';
import 'package:newflutter/core/resources/colors.dart';
import 'package:newflutter/services/navigation/navigation.dart';
import 'package:newflutter/shared/widgets/custom_button.dart';
import 'package:newflutter/shared/widgets/custom_text_field.dart';

import 'login_screen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ForgotPasswordScreenState createState() => ForgotPasswordScreenState();
}

class ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('استعادة كلمة المرور'),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                  child: CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.primaryColor.withValues(alpha:.9),
                      child: const Icon(
                        Icons.lock,
                        size: 50,
                        color: AppColors.whiteColor,
                      ))),
              const SizedBox(height: 50),
              const Text(
                'أدخل بريدك الإلكتروني لاستعادة كلمة المرور',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: emailController,
                hintText: 'البريد الإلكتروني',
              ),
              const SizedBox(height: 24),
              CustomElevatedButton(
                onTap: () {},
                buttonText: 'إرسال',
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {
                  AppNavigation.navigateReplacement(const LoginScreen());
                },
                child: const Center(
                  child: Text(
                    'العودة إلى تسجيل الدخول',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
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
