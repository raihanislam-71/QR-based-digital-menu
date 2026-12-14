import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Colors.orange;
  static Color scaffoldBg = Colors.grey.shade50;
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color black87 = Colors.black87;
  static const Color black12 = Colors.black12;

  static const Color red = Colors.red;
  static const Color redAccent = Colors.redAccent;
  static const Color green = Colors.green;
  static const Color amber = Colors.amber;
  static const Color teal = Colors.teal;
  static const Color grey = Colors.grey;
  static Color grey200 = Colors.grey.shade200;
  static Color grey300 = Colors.grey.shade300;
  static Color grey600 = Colors.grey.shade600;
  static Color grey700 = Colors.grey.shade700;

  static Color orange800 = Colors.orange.shade800;
  static Color green800 = Colors.green.shade800;
  static Color green700 = Colors.green.shade700;

  // Coupon dark card & accent palette
  static const Color couponCardBg = Color(0xFF212121);
  static const Color couponAccent = Color(0xFF8C9EFF);

  // Coupon chip colors
  static const Color chipTypeBg = Color(0xFFE8EAF6);
  static const Color chipTypeText = Color(0xFF3F51B5);
  static const Color chipActiveBg = Color(0xFFE8F5E9);
  static const Color chipActiveText = Color(0xFF2E7D32);
  static const Color chipLimitBg = Color(0xFFFFF3E0);
  static const Color chipLimitText = Color(0xFFE65100);
  static const Color chipExpiryBg = Color(0xFFFFEBEE);
  static const Color chipExpiryText = Color(0xFFB71C1C);

  // Order status card backgrounds
  static const Color pendingOrderCardBg = Color.fromARGB(255, 255, 254, 230);
  static const Color acceptedOrderCardBg = Color.fromARGB(255, 224, 245, 226);
}
