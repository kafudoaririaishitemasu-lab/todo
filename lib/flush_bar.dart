import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';

void showCustomFlushbar(BuildContext context) {
  Flushbar(
    message: "Couldn't refresh",
    duration: Duration(seconds: 2),
    flushbarPosition: FlushbarPosition.BOTTOM,
    backgroundColor: Colors.grey,
    margin: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
    borderRadius: BorderRadius.circular(8),
    icon: Icon(
      Icons.error_outline,
      color: Colors.white,
    ),
    messageColor: Colors.white,
  ).show(context);
}