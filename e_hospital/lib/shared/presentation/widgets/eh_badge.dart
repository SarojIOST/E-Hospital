// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class EhBadge extends StatelessWidget {
  const EhBadge({
    required this.text,
    this.backgroundColor,
    this.textColor,
    super.key,
  });

  final String text;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ?? _defaultBg(text);
    final fg = textColor ?? _defaultFg(text);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text.toUpperCase(),
        style: AppTextStyles.labelSmall.copyWith(
          color: fg,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Color _defaultBg(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
      case 'approved':
      case 'completed':
      case 'delivered':
        return AppColors.successLight;
      case 'pending':
      case 'processing':
      case 'requested':
        return AppColors.warningLight;
      case 'cancelled':
      case 'failed':
        return AppColors.errorLight;
      default:
        return AppColors.surface;
    }
  }

  Color _defaultFg(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
      case 'approved':
      case 'completed':
      case 'delivered':
        return AppColors.success;
      case 'pending':
      case 'processing':
      case 'requested':
        return AppColors.warning;
      case 'cancelled':
      case 'failed':
        return AppColors.error;
      default:
        return AppColors.textSecondary;
    }
  }
}
