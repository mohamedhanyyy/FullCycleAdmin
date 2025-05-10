import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:newflutter/services/shared_preferences/preferences_helper.dart';
import 'package:newflutter/shared/widgets/custom_button.dart';

import '../../../core/resources/colors.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomElevatedButton(
      color: Colors.red,
        borderColor: Colors.red,
        padding: 20,
        onTap: () {
          AwesomeDialog(
                  title: 'تسجيل الخروج',
                  desc: 'هل انت متأكد من تسجيل الخروج',
                  btnOkText: 'نعم',
                  btnCancelText: 'لا',
                  btnCancelOnPress: () {
                    Navigator.pop(context);
                  },
                  dialogType: DialogType.error,
                  btnOkColor: AppColors.primaryColor,
                  btnOkOnPress: () {
                    CacheHelper.logOut();
                  },
                  context: context)
              .show();
        },
        buttonText: 'تسجيل الخروج');
  }
}
