import 'package:flutter/material.dart';
import 'package:newflutter/core/extensions/string_extenstions.dart';
import 'package:newflutter/modules/home/screens/home_screen.dart';
import 'package:newflutter/services/navigation/navigation.dart';
import 'package:newflutter/shared/widgets/custom_button.dart';
import 'package:newflutter/shared/widgets/custom_text_field.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class ErrorModl{
  String? msg;
  int ? statusCode;
}

class _LoginScreenState extends State<LoginScreen> {
  final nameController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [

                const SizedBox(height: 100),
                Center(child: Image.asset('assets/images/cycle.png', height: 80)),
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
                  hintText: 'رقم الهوية',
                  keyboardType: TextInputType.number,

                  validator: (val)=>val!.cardValidator(val),
                ),
                // const SizedBox(height: 16),
                // CustomTextField(
                //   controller: nameController,
                //   hintText: 'رقم الهوية',
                //),
                const SizedBox(height: 10),
                // GestureDetector(
                //     onTap: () {
                //       AppNavigation.navigateReplacement(
                //           const ForgotPasswordScreen());
                //     },
                //     child: const Text(
                //       "نسيت كلمة المرور؟ ",
                //       style: TextStyle(
                //           decoration: TextDecoration.underline,
                //           color: Colors.green,
                //           fontSize: 15,
                //           fontFamily: AppConstants.fontFamily,
                //           fontWeight: FontWeight.w700),
                //     )),
                // const SizedBox(height: 24),
                const SizedBox(height: 16),

                CustomElevatedButton(
                  onTap: () {
                    if(formKey.currentState!.validate()){
                      AppNavigation.navigateReplacement(const HomeScreen());

                    }
                  },
                  buttonText: 'تسجيل الدخول',
                ),
                // GestureDetector(
                //     onTap: () {
                //       AppNavigation.navigateReplacement(RegisterScreen());
                //     },
                //     child: RichText(
                //       text: const TextSpan(
                //           style: TextStyle(
                //               color: Colors.grey,
                //               fontSize: 15,
                //               fontFamily: AppConstants.fontFamily,
                //               fontWeight: FontWeight.w700),
                //           text: 'ليس لديك حساب؟ ',
                //           children: [
                //             TextSpan(
                //               text: 'انشاء حساب',
                //               style: TextStyle(
                //                   fontFamily: AppConstants.fontFamily,
                //                   color: Colors.green,
                //                   fontSize: 12,
                //                   fontWeight: FontWeight.w500),
                //             ),
                //           ]),
                //     )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
