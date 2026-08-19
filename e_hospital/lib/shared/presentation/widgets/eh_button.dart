// ignore_for_file: prefer_const_constructors, require_trailing_commas, lines_longer_than_80_chars, unnecessary_breaks, use_raw_strings, prefer_const_literals_to_create_immutables
import 'package:e_hospital/app/theme/app_colors.dart';
import 'package:e_hospital/app/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class EhButton extends StatelessWidget {
  const EhButton({
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.color = AppColors.primary,
    this.textColor = AppColors.white,
    this.icon,
    super.key,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final Color color;
  final Color textColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    if (isOutlined) {
      return OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: color),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _buildChild(),
      );
    }
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: _buildChild(),
    );
  }

  Widget _buildChild() {
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            isOutlined ? color : textColor,
          ),
        ),
      );
    }
    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: isOutlined ? color : textColor),
          const SizedBox(width: 8),
          Text(text,
              style: AppTextStyles.button
                  .copyWith(color: isOutlined ? color : textColor)),
        ],
      );
    }
    return Text(text,
        style: AppTextStyles.button
            .copyWith(color: isOutlined ? color : textColor));
  }
}
