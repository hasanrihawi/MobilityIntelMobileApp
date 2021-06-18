// All the custom app dialogs UI will be present in this file.

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

showInfo(BuildContext context, String message) {
  EasyLoading.instance
    ..displayDuration = const Duration(seconds: 10)
    // ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = Theme.of(context).brightness == Brightness.dark
        ? EasyLoadingStyle.dark
        : EasyLoadingStyle.light
    // ..indicatorSize = 45.0
    ..radius = 10.0
    // ..progressColor = Colors.yellow
    // ..backgroundColor = Colors.green
    // ..indicatorColor = Colors.yellow
    // ..textColor = Colors.yellow
    // ..maskColor = Colors.blue.withOpacity(0.5)
    ..userInteractions = true
    ..dismissOnTap = true;
  EasyLoading.showInfo(message);
}

showErrorDialog(BuildContext context, String message) {
  // set up the button
  Widget okButton = TextButton(
    child: Text("OK"),
    onPressed: () {
      Navigator.of(context).pop();
    },
  );

  // set up the AlertDialog
  AlertDialog alert = AlertDialog(
    title: Text("Error"),
    content: Text(message),
    actions: [
      okButton,
    ],
  );

  showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      });
}
