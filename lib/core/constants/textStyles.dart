import 'dart:ui';

import 'package:flutter/material.dart';

import 'colours.dart';

class appTextStyles {
  static const TextStyle appointment = const TextStyle(
    fontSize: 12.0,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle shopButton = const TextStyle(
    fontSize: 16.0,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle userPointHL = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.topHomeColor,
  );

  static const TextStyle userPointValue = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.topHomeColor,
  );

  static const TextStyle prodTitle = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Colors.grey,
  );

  static const TextStyle prodDesc = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static const TextStyle prodPrice = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Color(0xFF01894e),
  );

  static const TextStyle prodPriceDiscount = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: Colors.grey,
  );
}
