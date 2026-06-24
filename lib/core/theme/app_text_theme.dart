import 'package:flutter/material.dart';
import 'package:flutter_ioc/core/theme/app_colors.dart';

class AppTextTheme {
  AppTextTheme._();

  static const textTheme = TextTheme(
    // display — số liệu lớn, tiêu đề màn hình
    displayLarge: TextStyle(
      color: AppColors.text,
      fontSize: 32,
      fontWeight: FontWeight.bold,
    ),
    displayMedium: TextStyle(
      color: AppColors.text,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),

    // title — tiêu đề card, section
    titleLarge: TextStyle(
      color: AppColors.text,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      color: AppColors.text,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),

    // body — nội dung chính
    bodyLarge: TextStyle(
      color: AppColors.textSecondary,
      fontSize: 16,
    ),
    bodyMedium: TextStyle(
      color: AppColors.textSecondary,
      fontSize: 14,
    ),

    // caption — nhãn phụ, ghi chú
    bodySmall: TextStyle(
      color: AppColors.textHint,
      fontSize: 12,
    ),
    labelSmall: TextStyle(
      color: AppColors.textHint,
      fontSize: 11,
    ),
  );
}
