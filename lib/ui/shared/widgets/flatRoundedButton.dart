import 'package:flutter/material.dart';

ButtonTheme flatRoundedButton(
    String title,
    Color backGroundcolor,
    Color textColor,
    double width,
    double height,
    double fontSize,
    VoidCallback onCustomButtonPressed,
    {bool isLoading = false}) {
  final ButtonStyle buttonStyle = ElevatedButton.styleFrom(
      onPrimary: backGroundcolor,
      primary: backGroundcolor,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(9.0),
          side: BorderSide(color: backGroundcolor)));

  return ButtonTheme(
      minWidth: width,
      height: height,
      child: ElevatedButton(
        style: buttonStyle,

        onPressed: onCustomButtonPressed,
        // color: backGroundcolor,
        // textColor: Colors.white,
        child: Container(
          width: width,
          height: height,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title,
                  style: TextStyle(fontSize: fontSize, color: textColor)),
              Visibility(visible: isLoading, child: SizedBox(width: 10)),
              Visibility(
                  visible: isLoading,
                  child: SizedBox(
                      width: 20,
                      height: 20,
                      child: new CircularProgressIndicator()))
            ],
          ),
        ),
      ));
}
