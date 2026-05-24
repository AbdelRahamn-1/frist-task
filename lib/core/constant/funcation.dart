import 'package:flutter/material.dart';

extension Navigations on BuildContext{
   void pushReplacement( Widget screen) =>
  Navigator.pushReplacement(this , MaterialPageRoute(builder: (_) => screen));
}

extension Navigations1 on BuildContext {
  void pushAndRemove(Widget screen) =>
      Navigator.pushAndRemoveUntil(
        this,
        MaterialPageRoute(builder: (_) => screen),
        (Route<dynamic> route) => false, 
      );
}