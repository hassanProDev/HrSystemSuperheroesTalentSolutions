import 'package:flutter/material.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/color_manager.dart';

class GlobalDrawerBtn extends StatelessWidget {
  final String text;
  final Color? color;
  final void Function()? onPressed;
  final TextStyle? style;

  const GlobalDrawerBtn({
    super.key,
    required this.text,
    this.color,
    this.onPressed,this.style
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? ColorManager.blueColor,
      ),
      child: Text(text, style:style?? AppFont.white16),
    );
  }
}
