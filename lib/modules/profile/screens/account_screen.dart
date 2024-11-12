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
            child: Text('personal account')),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: InkWell(
              child: Text('complete info'),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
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
            Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 4),
              child: Text(
                ' ${"user"} ${PreferencesHelper.getName}',
              ),
            ),

            if (!PreferencesHelper.isVisitor) ...[
              ProfileButton(
                  imagePath: 'assets/icons/wallet.svg',
                  text: 'my wallet',
                  onTap: () {
                    // AppNavigation.navigate(const WalletScreen());
                  }),
              ProfileButton(
                  imagePath: 'assets/icons/carr.svg',
                  text: 'My car',
                  onTap: () {
                    // AppNavigation.navigate(UserCarsScreen(addOrder: false));
                  }),
              ProfileButton(
                  imagePath: 'assets/icons/marker.svg',
                  text: 'saved locations',
                  onTap: () {
                    // AppNavigation.navigate(const UserAddressesScreen());
                  }),

              ProfileButton(
                  imagePath: 'assets/icons/notiff.svg',
                  text: 'notification',
                  onTap: () {
                    // AppNavigation.navigate(NotificationsScreen(
                    //   hasBackButton: true,
                    // ));
                  }),
              ProfileButton(
                  imagePath: 'assets/icons/settings.svg',
                  text: 'Settings',
                  onTap: () {
                    // AppNavigation.navigate(const SettingsScreen());
                  }),
            ] else
              ProfileButton(
                  imagePath: 'assets/icons/person.svg',
                  text: 'login',
                  onTap: () {
                    AppNavigation.navigateOffAll(const LoginScreen());
                  }),
            ProfileButton(
                imagePath: 'assets/icons/problem.svg',
                text: 'help',
                onTap: () {
                  // AppNavigation.navigate(ComplainsScreen());
                }),
            ProfileButton(
                imagePath: 'assets/icons/likebook.svg',
                text: 'privacy policy',
                onTap: () {
                  // AppNavigation.navigate(PrivacyPolicyScreen());
                }),
            ProfileButton(
                imagePath: 'assets/icons/info.svg',
                text: 'knowoctops',
                onTap: () async {
                  // if (await launchUrl(
                  //   Uri.parse('https://okhtboot.com/home'),
                  //   mode: LaunchMode.externalApplication,
                  // )) {
                  //   throw Exception(
                  //       'Could not launch https://okhtboot.com/home');
                  // }
                }),
            if (!PreferencesHelper.isVisitor) ...[
              ProfileButton(
                  imagePath: 'assets/icons/trash.svg',
                  text: 'delete account',
                  onTap: () {
                    // buildAwesomeDialog().show();
                  }),
            ],
            Padding(
                padding: const EdgeInsets.only(bottom: 120, top: 10),
                child: CustomElevatedButton(
                  borderColor: Colors.red,
                  color: AppColors.pinkColor,
                  fontColor: AppColors.whiteColor,
                  padding: 16,
                  onTap: () {
                    PreferencesHelper.logOut();
                    RestartWidget.restartApp();
                  },
                  buttonText: 'logout',
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset('assets/icons/logout.svg'),
                      const SizedBox(width: 8),
                      const Text('logout', ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

 }
