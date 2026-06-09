 import 'package:flutter/material.dart';

import '../../core/resources/colors.dart';
import '../../core/resources/styles.dart';
import '../../services/navigation/navigation.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? hintText;
  final Color? hintColor;
  final int? maxLines;
  final Color? fillColor;
  final Color borderColor;
  final IconData? prefixIcon;
  final FocusNode? focusNode;
  final double borderRadius;
  final double? hintFontSize;
  final IconData? suffixIcon;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmit;
  final TextInputAction textInputAction;

  const CustomTextField({
    super.key,
    required this.controller,
    this.hintText,
    this.maxLines,
    this.focusNode,
    this.borderRadius = 6,
    this.hintColor,
    this.hintFontSize,
    this.fillColor ,
    this.borderColor = AppColors.borderColor,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.onSubmit,
    this.textInputAction = TextInputAction.done,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      onFieldSubmitted: onSubmit,
      focusNode: focusNode,
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      decoration: InputDecoration(
        hintText: hintText ,
        contentPadding: EdgeInsets.zero,
        hintStyle:
            lightGrey15W400.copyWith(color: hintColor??Theme.of(context).hintColor, fontSize: hintFontSize),
        labelStyle: lightGrey15W400,
        fillColor: fillColor??Theme.of(AppNavigation.context).secondaryHeaderColor,
        prefixIconConstraints: const BoxConstraints(),
        filled: true,
        prefixIcon: prefixIcon != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child:  Icon(prefixIcon!),
              )
            :const SizedBox(width: 10),
        suffixIcon: suffixIcon != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Icon(suffixIcon!),
              )
            : const SizedBox(width: 10),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: borderColor),
            borderRadius: BorderRadius.circular(borderRadius)),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: borderColor.withValues(alpha:0.7)),
            borderRadius: BorderRadius.circular(borderRadius)),
        errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red),
            borderRadius: BorderRadius.circular(borderRadius)),
        focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.redAccent),
            borderRadius: BorderRadius.circular(borderRadius)),
      ),
      validator: validator,
      onChanged: onChanged,
    );
  }
}
