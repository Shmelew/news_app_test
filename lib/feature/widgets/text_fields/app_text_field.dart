import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theme/theme_extensions.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.borderRadius = 12,
    required this.hintText,
    required this.suffixIconPath,
    this.obscureText = false,
    this.onChanged,
    required this.controller,
  });

  final void Function(String value)? onChanged;
  final double borderRadius;
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final String suffixIconPath;

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: context.color.primary,
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide(width: 2, color: context.color.background2),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 2, color: context.color.background2),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 2, color: context.color.background2),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(width: 2, color: context.color.background2),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        fillColor: context.color.background,
        filled: true,
        prefixIcon: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: SvgPicture.asset(
            suffixIconPath,
            colorFilter: ColorFilter.mode(
              context.color.mainText,
              BlendMode.srcIn,
            ),
          ),
        ),
        contentPadding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 12,
          bottom: 12,
        ),
        hintText: hintText,
        hintStyle: context.text.s17w400.copyWith(color: context.color.mainText),
      ),
      obscureText: obscureText,
    );
  }
}
