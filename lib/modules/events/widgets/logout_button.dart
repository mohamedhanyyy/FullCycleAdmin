import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:newflutter/services/shared_preferences/preferences_helper.dart';

import '../../../core/resources/colors.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: (){
    AwesomeDialog(

        title: 'تسجيل الخروج' ,
        desc: 'هل انت متأكد من تسجيل الخروج' ,
        btnOkText: 'نعم' ,
        btnCancelText: 'لا' ,
        btnCancelOnPress: (){
          Navigator.pop(context);
        },
        dialogType: DialogType.error,
        btnOkColor: AppColors.primaryColor,
        btnOkOnPress: () {
          CacheHelper.logOut();
        }, context: context)
    .show();
    }, icon: Icon(Icons.logout,color: Colors.red,size: 30));
  }
}
