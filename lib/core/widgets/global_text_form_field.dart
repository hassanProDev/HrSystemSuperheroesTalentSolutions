import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/core/color_manager.dart';

class GlobalTextFormField extends StatelessWidget {
  final String hint;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool suffixIcon;
  final void Function()? onTap;
  final IconData? icon;
  final bool? enabled;
  final int? maxLines;
  final bool notRequired;

  const GlobalTextFormField({
    super.key,
    required this.hint,
    this.controller,
    this.keyboardType,
    this.onTap,
    this.suffixIcon=false,
    this.icon,
    this.maxLines = 1,
    this.enabled,
    this.obscureText = false,
    this.notRequired= false
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      readOnly: enabled??false,
      maxLines: maxLines,
      validator: (value){
        if(notRequired)return null;
        if(value== null || value.isEmpty)return "Please Enter $hint";
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        isDense: true,
        suffixIcon: suffixIcon
            ?
             InkWell(onTap: onTap, child: Icon(icon ?? Icons.calendar_today)):null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.r),
          borderSide: BorderSide(color: ColorManager.textGrayColor),
        ),
      ),
    );
  }
}
