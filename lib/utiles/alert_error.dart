import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';

class AlertError {
  static Widget flushMessage(
      String message,
      BuildContext context, {
        FlushbarPosition flushPosition = FlushbarPosition.TOP,
        Color bgColor = Colors.red,
        IconData icon = Icons.error,
        double positionOffset = 20.0,
      }) {
    return Flushbar(
      message: message,
      duration: const Duration(seconds: 3),
      flushbarPosition: flushPosition,
      backgroundColor: bgColor,
      reverseAnimationCurve: Curves.easeInOut,
      positionOffset: positionOffset,
      borderRadius: BorderRadius.circular(10.0),
      icon: Icon(icon),
      padding: const EdgeInsets.all(20.0),
      margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      forwardAnimationCurve: Curves.decelerate,
    );
  }
}
