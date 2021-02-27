import 'package:flutter/material.dart';

ButtonTheme flatRoundedButton(
    String title,
    Color backGroundcolor,
    Color textColor,
    double width,
    double height,
    double fontSize,
    VoidCallback onCustomButtonPressed) {
  return ButtonTheme(
      minWidth: width,
      height: height,
      child: RaisedButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(9.0),
            side: BorderSide(color: backGroundcolor)),
        onPressed: onCustomButtonPressed,
        color: backGroundcolor,
        textColor: Colors.white,
        child:
            Text(title, style: TextStyle(fontSize: fontSize, color: textColor)),
      ));
}
