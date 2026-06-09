import 'package:flutter/material.dart';
import 'package:newflutter/core/resources/colors.dart';
import 'package:newflutter/services/shared_preferences/preferences_helper.dart';

import 'logout_button.dart';

class CustomDrawer extends StatefulWidget {
  CustomDrawer({super.key, required this.hasLogout});
  final bool hasLogout;

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}


class _CustomDrawerState extends State<CustomDrawer> {
  bool val = CacheHelper.getSwitch;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SizedBox(height: 100),
        SwitchListTile.adaptive(
            activeColor: AppColors.primaryColor,
            title: Text('URL'),
            subtitle: Text("قم بتغيير العنوان"),
            value: val,
            onChanged: (val) async {
              setState(() {
                this.val = val;
              });
              await CacheHelper.saveSwitch(val: val);
            }),
        SizedBox(height: 10),
        if (widget.hasLogout) LogoutButton(),
      ],
    );
  }
}
