import 'package:bookly_app/core/utils/styles.dart';
import 'package:flutter/material.dart';

class CustomButtonBooksAction extends StatelessWidget {
  const CustomButtonBooksAction({super.key, required this.textColor, required this.backgroundColor, this.borderRadius, required this.text, this.onPressed});
  final Color backgroundColor;
  final Color textColor;
  final BorderRadius? borderRadius;
  final String text;
   final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      height: 48,
      child: TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
            borderRadius:borderRadius??  BorderRadius.circular(16)
        ),
      ) ,child: Text(text,style: Styles.textStyle16.copyWith(
        color: textColor,
      ),)),
    );
  }
}
