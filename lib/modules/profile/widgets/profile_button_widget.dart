 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/resources/colors.dart';

class ProfileButton extends StatelessWidget {

  const ProfileButton(
      {super.key,
      required this.icon,
      required this.text,
      required this.onTap});
  final  IconData icon;
  final String text;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          onTap();
        },
        child: Container(
          height: 72.h,
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 20),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xffF9FAFB),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primaryColor,
                child: Icon(icon,color: AppColors.whiteColor,),
              ),
              const SizedBox(width: 10),
              Text(
                text
               ),
              const Spacer(),
              SvgPicture.asset('assets/icons/profileArrow.svg')
            ],
          ),
        ));
  }
}
