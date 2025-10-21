import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextStyles {
  static const TextStyle largeBold = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const TextStyle mediumBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const TextStyle small = TextStyle(
    fontSize: 11,
    color: AppColors.textGray,
  );

  static const TextStyle smallBold = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.bold,
  );
}
