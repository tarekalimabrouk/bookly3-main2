import 'package:bookly/core/utils/styles.dart';
import 'package:flutter/material.dart';

class CustomButon extends StatelessWidget {
  const CustomButon(
      {super.key,
      required this.backgroundColor,
      required this.textColor,
      this.borderRadius, required this.text,  this.fontSized,this.onPressd});
  final Color backgroundColor;
  final Color textColor;
  final BorderRadius? borderRadius;
  final String text;
  final double? fontSized;
  final void Function()? onPressd;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: TextButton(
         onPressed: onPressd,
        style: TextButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ??
                BorderRadius.circular(
                  16,
                ),
          ),
        ),
        child: Text(
          text,
          style: Styles.textSyle18
              .copyWith(color: textColor, fontWeight: FontWeight.w900,
              fontSize: fontSized,
              ),
        ),
      ),
    );
  }
}
