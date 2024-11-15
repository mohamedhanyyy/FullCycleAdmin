 import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


import '../../../core/resources/colors.dart';
import '../../../services/navigation/navigation.dart';
import '../../../services/shared_preferences/preferences_helper.dart';
import '../../../shared/functions/restart_app.dart';
 import '../../../shared/widgets/custom_button.dart';
 import '../../auth/screens/login_screen.dart';
import '../widgets/profile_button_widget.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 13.0),
            child: Text('المعلومات الشخصية')),

      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.grey,
                    minRadius: 40,
                    child: SvgPicture.asset('assets/icons/user1.svg'),
                  ),
                  const Positioned.fill(
                    top: 50,
                    right: 50,
                    child: CircleAvatar(
                      backgroundColor: AppColors.primaryColor,
                      radius: 4,
                      child:
                          Icon(Icons.add, color: AppColors.whiteColor, size: 20),
                    ),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.only(top: 16, bottom: 4),
                child: Text(
                  ' محمد هاني',
                ),
              ),

              if (!PreferencesHelper.isVisitor) ...[

                ProfileButton(
                    icon: Icons.location_city,
                    text: 'مواقعي المحفوظة',
                    onTap: () {
                      // AppNavigation.navigate(const UserAddressesScreen());
                    }),

                ProfileButton(
                    icon: Icons.notification_add,
                    text: 'الاشعارات',
                    onTap: () {
                      // AppNavigation.navigate(NotificationsScreen(
                      //   hasBackButton: true,
                      // ));
                    }),
                ProfileButton(
                    icon: Icons.settings,
                    text: 'الإعدادات',
                    onTap: () {
                      // AppNavigation.navigate(const SettingsScreen());
                    }),
              ] else
                ProfileButton(
                    icon: Icons.login,
                    text: 'تسجيل الدخول',
                    onTap: () {
                      AppNavigation.navigateOffAll(const LoginScreen());
                    }),
              ProfileButton(
                  icon: Icons.info,
                  text: 'المساعدة',
                  onTap: () {
                    // AppNavigation.navigate(ComplainsScreen());
                  }),
              ProfileButton(
                  icon: Icons.policy,
                  text: 'سياسة الخصوصية',
                  onTap: () {
                    // AppNavigation.navigate(PrivacyPolicyScreen());
                  }),
              ProfileButton(
                  icon: Icons.info_outline,
                  text: 'تعرف عنَا',
                  onTap: () async {
                    // if (await launchUrl(
                    //   Uri.parse('https://okhtboot.com/home'),
                    //   mode: LaunchMode.externalApplication,
                    // )) {
                    //   throw Exception(
                    //       'Could not launch https://okhtboot.com/home');
                    // }
                  }),

              Padding(
                  padding: const EdgeInsets.only(bottom: 120, top: 10),
                  child: CustomElevatedButton(
                    borderColor: Colors.red,
                    color: Colors.red,
                    fontColor: AppColors.whiteColor,
                    padding: 16,
                    onTap: () {
                      PreferencesHelper.logOut();
                      RestartWidget.restartApp();
                    },
                    buttonText: 'تسجيل الخروج',
                    widget: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset('assets/icons/logout.svg'),
                        const SizedBox(width: 8),
                        const Text('تسجيل الخروج', ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

 }
